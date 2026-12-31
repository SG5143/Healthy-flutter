# 기존 앱의 데이터 동기화·충돌·삭제·시간 처리

분석 대상은 `../old_app`의 Flutter 클라이언트다. 서버 코드와 실제 API 응답은 확인하지 않았다. 아래 현행 동작과 구현 전 확인 항목을 향후 specs 작성의 참고로 사용한다. API 목록은 [00-inventory.md](00-inventory.md)에 있다.

## 1. 저장 구조와 식별자

| 항목 | 의미 |
|---|---|
| id | 기기별 SQLite 자동 증가 PK |
| syncId | 약·로그의 클라이언트 UUID, 기기와 서버 간 논리적인 매칭 키 |
| serverId | 서버 등록 성공 후 얻는 ID. 등록 전 null |
| medicineSyncId | 로그·알림이 부모 약의 syncId를 참조하는 외래 키 |
| isSynced | 로컬 변경을 서버에 전송했거나 서버 데이터로 갱신한 상태 |
| isDeleted | 로컬 삭제 표시. 서버에서는 deletedAt을 확인 |
| lastUpdatedAt | 로컬 변경 또는 서버 수정 시각. Pull 충돌 판단에는 현재 사용하지 않음 |

Drift 스키마 v11에서 약과 로그는 동기화 대상이며 알림은 로컬 설정이다. 외래 키 cascade가 있어 약을 물리 삭제하면 자식 로그·알림 행도 지워진다. 약 사진은 앱 문서 디렉터리 medicine_images에 저장하고 DB에는 경로를 둔다.

근거 파일은 `lib/database/app_database.dart`, `lib/data/models/my_medicine.dart`다. 이후 R은 `lib/features/record/repositories/medicine_record_repository.dart`, V는 `lib/features/record/providers/my_medicine_view_model.dart`, DB는 `lib/database/app_database.dart`를 뜻한다.

## 2. 동기화 흐름

| 시작 계기 | 처리 |
|---|---|
| 앱 시작, 로그인, ViewModel 초기화 | V.syncWithServer 호출 |
| 내 약 당겨서 새로고침 | forceFull=true |
| 등록·복용·직접 정보/사진 수정·종료 | 로컬 저장 후 개별 업로드 또는 로그 전송 시도 |
| 약 삭제 | 삭제 표시 후 fullSync 호출 |
| 인증 정보 없음 | fullSync 중단, idle |

`fullSync()`의 순서와 체크포인트는 다음과 같다.

1. processingDeletions — 삭제 표시된 약을 서버에 삭제 요청하고 로컬 정리.
2. uploadingMedicines — isSynced=false인 약 중 미삭제 항목을 전송. serverId 유무에 따라 POST/PUT 결정. 서버의 ID와 수정 시각을 저장.
3. syncingLogs — 미동기화 로그의 부모 약 serverId가 정수로 변환 가능할 때 등록. 기존 serverId가 있는 로그는 건너뜀.
4. pullingServer — GET /record/medicines/sync로 서버 변경분 수신.
5. completed — 진행 상태 변경 및 체크포인트 제거.

각 단계 완료 시 SharedPreferences의 lastSyncCheckpoint에 단계명을 기록한다. 재실행 때 삭제·약 업로드·로그 업로드의 마지막 완료 단계 다음부터 시작한다. Pull 완료 직후 중단된 경우에는 처음부터 시작한다. forceFull은 lastSyncTime만 지우고 체크포인트는 유지한다.

R.fullSync는 401/403 예외가 전달되면 idle로 전환하고, 다른 전파된 예외는 failed 상태와 오류를 알린다. 일부 개별 전송 오류는 메서드 내부에서 기록만 하고 계속하므로 completed 상태가 모든 항목의 전송 성공을 보장하지 않는다. Pull 내부 인증 오류도 반환 처리되어 단계 완료로 이어질 수 있다. V의 진행 상태 구독과 로컬 DB 감시로 화면을 갱신한다.

### 증분 및 전체 수신

- lastSyncTime이 있으면 해당 시각을 서버에 전송한다.
- 기준 시각이 없거나 마지막 동기화부터 7일 이상 경과하면 전체 수신한다.
- 수신한 medicine/logs를 처리한 후 응답 timestamp를 다음 기준으로 저장하고, 없으면 기기 현재 UTC 시각을 사용한다.
- 전체 수신 시 응답에 없는 동기화 완료 약을 물리 삭제한다. DB.getAllMedicines가 active 및 미삭제 항목만 반환하므로 종료·삭제 표시 행은 이 정리 범위에서 빠진다.
- 이미지 다운로드 실패 시 원래 URL을 사용하는 경로가 있다. 서버 데이터의 itemSeq 유무에 따라 커스텀 필드 또는 공공 약 상세 필드를 DB에 매핑한다.
- 서버 상태 ACTIVE/COMPLETED/STOPPED는 각각 active/completed/archived로 변환한다.

근거는 R의 fullSync, _resolveResumeStartStage, _pullFromServer, _buildMedicineUploadPayload, syncLogs 및 DB.getAllMedicines다.

## 3. 충돌 처리

| 상황 | 현재 동작 |
|---|---|
| 서버가 약 deletedAt을 전달 | 로컬 수정 여부와 관계없이 약 및 이미지 물리 삭제 |
| 동일 syncId 약의 로컬 isSynced=false | 서버 일반 갱신 건너뜀. 해당 응답의 로그 처리도 건너뜀 |
| 동일 syncId 약의 로컬 isDeleted=true | 서버가 활성 상태로 보내면 무시 |
| 동기화 완료 약에 서버 변경분 도착 | 수정 시각 비교 없이 서버 데이터로 upsert |
| 서버 약 syncId 누락 | 새 UUID 생성. serverId만 같은 행에 대한 일반 Pull 매칭은 확인 필요 |
| 로그에 deletedAt 존재 | syncId 기준 물리 삭제 |
| 서버의 일반 로그 변경 | 같은 syncId의 행을 서버 데이터로 갱신하거나 삽입. 로컬 미동기화 변경 및 삭제 표시 보호 조건 없음 |
| 복용 기록 추가 | DB 트랜잭션에서 로그 삽입과 약 currentStep 증가, lastTakenAt, 목표 완료 상태 변경을 함께 처리 |

약 전송 시 medicineType은 totalSteps 유무에 따라 PRESCRIPTION/SUPPLEMENT를 선택하는 반면, Pull은 itemSeq 유무로 로컬 medicineType을 선택한다. 진행 횟수와 마지막 복용 시각은 약 업로드 payload에 직접 포함되지 않으며 서버 로그 처리로 집계하는 것을 전제로 한다.

근거는 R._pullFromServer, _upsertLogsFromServer, uploadSingle 및 DB.upsertMedicineFromServer, takeMedicineWithLog다.

## 4. 삭제와 종료

| 조작 | 로컬 | 서버 및 후속 처리 |
|---|---|---|
| 복용 종료 | status=completed, isDeleted=false, isSynced=false | 약 PUT. 종료 이력 유지 |
| 약 삭제 | isDeleted=true, isSynced=false | 다음 삭제 단계에서 DELETE |
| 서버 미등록 약 삭제 | 약·이미지 물리 삭제 | 통신 없음 |
| 서버 약 삭제 성공 | 약·이미지 물리 삭제, 외래 키 자식 행 연쇄 삭제 | 서버 DELETE 완료 |
| 서버 약 삭제 404 | isDeleted=true, isSynced=true 유지 | 활성 응답으로 인한 부활 방지 의도. DB.getDeletedMedicines가 isSynced를 검사하지 않아 재호출 가능 |
| 서버 약 삭제 기타 오류 | 삭제 표시 유지 | 이후 동기화에서 재시도 가능. 인증 오류는 전파 |
| 로그 삭제 | 서버 DELETE 시도 후 로컬 소프트 삭제 및 부모 currentStep 감소, active로 변경하는 트랜잭션 | 실패해도 로컬 삭제 진행 |
| 로그 수정 | 로컬 먼저 저장, isSynced=false | serverId 존재 시 PUT, 200이면 isSynced=true |
| 서버 로그 삭제 수신 | 로그 물리 삭제 | 부모 상태는 서버 약 데이터로 갱신 |
| 이미지 삭제 | 파일 삭제 후 경로 비움 | 직접 PUT에 deleteImage=true 포함 |

로그아웃 및 탈퇴에서는 서버 요청 성패와 무관하게 finally에서 로컬 예약 알림, DB, 보안 저장소, 쿠키와 동기화 체크포인트를 초기화한다. 자동 세션 만료 경로인 DioClient._handleForceLogout은 보안 저장소와 쿠키를 지우고 콜백을 호출하므로 실제 콜백까지 포함하여 동일한 정리가 되는지 확인해야 한다.

근거는 R._processPendingDeletions, _hardDeleteLocalItem, deleteMedicationLog, updateLog, updateMedicineImage, V.archiveMedicine, deleteMedicine, DB.deleteLog, `lib/data/repositories/auth_repository.dart`, `lib/core/network/dio_client.dart`다.

## 5. UTC와 한국 시간

한국 표준시(KST)는 UTC+09:00이다. 예를 들어 2026-12-31 15:30 UTC와 2027-01-01 00:30 KST는 같은 순간이며 한국 날짜 기준으로는 1월 1일 복용 기록이다.

| 처리 지점 | 실제 코드 동작 | 확인할 사항 |
|---|---|---|
| 약·로그 수신 | R._parseServerTime 및 MyMedicine의 파서가 끝에 Z가 없으면 Z를 붙여 UTC로 해석하고 toLocal 호출 | 오프셋(+09:00 등)이 이미 붙은 값에 Z를 붙이면 파싱 오류 가능. toLocal은 기기 시간대 |
| 약 업로드 응답 updatedAt | R._extractServerUpdatedAt의 DateTime.tryParse 사용 | 시간대 없는 문자열의 해석이 Pull과 다름 |
| 복용 시각 생성 및 전송 | V에서 DateTime.now, syncLogs에서 takenAt.toIso8601String | 기기 로컬 시각은 오프셋 없는 문자열로 전송됨. API의 시간대 규칙 확인 필요 |
| 증분 기준 | 응답 timestamp 원문 또는 DateTime.now().toUtc().toIso8601String | 서버 제공 시각 형식과 경계 포함 여부 |
| 오늘 복용 여부·최근 복용 표시 | toUtc().add(Duration(hours:9)) 후 날짜 또는 시간 부분 사용 | 한국 날짜 기준 계산. 더한 값의 UTC 표시를 실제 시각으로 재전송하지 않도록 주의 |
| 최근 7일 통계·로그 화면 | V.getWeeklyStats는 기기 DateTime.now 기준 날짜 경계, 로그 화면은 DateFormat으로 표시 | 해외 시간대에서 한국 날짜 기준과 달라질 수 있음 |
| 종료 이력 | MedicineHistory는 takenAt을 DateTime.parse로 읽음 | 일반 Pull 파서와 통일 필요 |
| 알림 | NotificationService에서 timezone 초기화 후 Asia/Seoul 지정. TZDateTime으로 매일 또는 요일별 반복 예약 | 기기 시간대 변경에도 한국 시각으로 동작. 다음 알림 UI 계산과 일치하는지 점검 |

근거 파일은 R, V, `lib/data/models/my_medicine.dart`, `lib/data/models/medicine_history.dart`, `lib/core/services/notification_service.dart`, `lib/features/record/screens/{my_medicine_view,ended_medications_view,weekly_statistics_section}.dart`, `lib/features/record/screens/sections/completed_medication_section.dart`다.

## 6. 구현 전 확인할 요구사항

다음 항목은 기존 소스에서 발견한 불일치 또는 서버 계약이 필요한 사항이다. 새 앱의 정책은 사용자 확인 및 specs 작성 과정에서 확정한다.

| 항목 | 확인 질문 |
|---|---|
| 충돌 정책 | 약·로그별 최신 수정 시각 비교, 서버 우선, 로컬 미전송 우선 중 어떤 정책을 적용할 것인가? 서버 삭제가 항상 우선인가? |
| 재시도 | 기존 serverId가 있는 로그는 syncLogs에서 제외되고, 삭제 전용 로그 대기 처리도 없다. 오프라인 수정·삭제 재전송을 어떻게 지원할 것인가? 미등록 삭제 로그가 업로드되지 않도록 어떻게 구분할 것인가? |
| 멱등성과 중복 동기화 | 동일 syncId 재전송 시 서버의 중복 처리 보장과 동시 동기화 요청 직렬화 방식은 무엇인가? |
| 전체 수신·체크포인트 | 개별 항목 실패 시 단계 완료를 허용할 것인가? forceFull 요청 시 체크포인트도 초기화할 것인가? 전체 수신에 종료 약 및 삭제 이력을 포함하는가? |
| 삭제 | 서버 tombstone 보존 기간과 404 의미는 무엇인가? 약 삭제 시 기기 알림 예약도 즉시 취소하는가? 이미지 삭제 요청 재시도 시 deleteImage 의도를 어떻게 보존할 것인가? |
| 복용 집계 | 목표 횟수 유무와 공공 약/직접 등록 구분을 별도 속성으로 관리하는가? 목표 마지막 로그 업로드 시 active 목록에서 제외되는 문제와 로그 삭제 후 마지막 복용 시각 재계산을 어떻게 처리할 것인가? |
| 시간 계약 | 오프셋 포함 ISO 8601 UTC를 통신·저장 표준으로 할 것인가? 한국 날짜로 통계 및 알림을 일관되게 처리할 것인가? |
| 계정 전환 | 명시적 로그아웃·탈퇴와 자동 만료에서 동일한 로컬 DB, 체크포인트, 사진, 알림 정리 정책을 적용하는가? |

검증 시에는 오프라인 생성·수정·삭제, 실패 단계 재시도, 기기 두 대의 동시 변경, 404 삭제와 전체 수신, 7일 경과, 한국 자정 전후 및 다른 기기 시간대, 계정 전환을 각각 재현할 필요가 있다.
