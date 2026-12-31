---
description: "앱 공통 기반 구현 및 검증 작업 목록"
---

# 작업 목록: 앱 공통 기반

**입력**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md), [data-model.md](data-model.md), [서비스 계약](contracts/foundation-services.md), [UI 계약](contracts/foundation-ui.md), [quickstart.md](quickstart.md)

**테스트**: 명세 및 헌법 v1.0.1에 따라 핵심 로직 테스트를 필수로 작성한다. 검증 목표 또는 계약에 해당하는 실패를 먼저 확인하고 구현 후 성공을 검증한다.

**구성**: 먼저 공통 필수 기반을 준비하고 US1(P1), US3(P1), US2(P2) 순으로 독립 인수 기준을 검증한다.

## 작업 형식과 경로

- `- [X] T001 [P] [US1] 설명 및 파일 경로` 형식을 사용한다. P는 같은 선행 작업을 완료하면 다른 파일에서 병행 가능한 작업을 표시한다.
- 실제 프로젝트 루트 기준으로 `lib/`, `test/`, `integration_test/`, `ios/` 경로를 사용한다.
- 필드 제약의 기준은 `data-model.md`다. 생성 파일은 생성 도구로만 변경한다.
- 기존 앱 로컬 데이터 및 운영 서버 계정은 사용하지 않는다. 로그인, 약 검색, 동기화, 실제 업무 CRUD, 알림 예약과 후속 화면은 구현 범위에서 제외한다.

## Phase 1: 설정 및 공통 인프라 준비

**목적**: 기존 Flutter 프로젝트에 필요한 의존성 및 iOS 플랫폼 설정만 준비한다.

- [X] T001 `pubspec.yaml`에 research.md 기준 provider, dio, drift, shared_preferences, flutter_secure_storage, path_provider, path, uuid, timezone 및 개발 의존성 drift_dev, build_runner, integration_test를 추가하고 `flutter pub get`으로 `pubspec.lock` 해석 버전 및 Flutter/Dart 호환성을 확인한다.
- [X] T002 [P] `ios/Runner/Runner.entitlements`와 `ios/Runner.xcodeproj/project.pbxproj`에 현재 보호 저장소 패키지 요구사항대로 새 앱 전용 Keychain 설정 및 Debug/Profile/Release entitlement 연결을 구성하고 iOS 배포 대상과 플러그인 호환성을 확인한다.
- [X] T003 [P] `analysis_options.yaml`, `lib/main.dart`, `test/widget_test.dart`의 현행 초기 템플릿 및 검증 환경을 확인하고 기존 분석 규칙을 유지한다. 초기 앱의 동작 변경은 US1에서 처리한다.

**확인점**: 의존성 해석이 성공하고 기존 프로젝트와 iOS 설정에 필요한 변경 범위가 확인된다.

## Phase 2: 선행 기반

**목적**: 모든 스토리에서 재사용할 시간, 데이터, 설정, 보호 저장소, 통신 기반을 준비한다. T004~T007의 테스트는 대응 구현 전에 작성한다.

### 기반 테스트

- [X] T004 [P] `test/core/time/app_time_test.dart`에 UTC 밀리초 왕복, 밀리초 미만 내림(음수 epoch 포함), offset 입력 정규화, 시간대 없는 문자열 거부, 한국 자정 전후 UTC 날짜 범위 및 기기 시간대 독립성 시험을 작성한다(FR-009, SC-006).
- [X] T005 [P] `test/core/database/app_database_test.dart`에 신규 v1 빈 테이블, DB 재개방·값 유지, 데이터 모델 네 조합, 기본값 및 선택 필드, 약·로그 localRevision 저장 및 재개방, 삭제 대기·확인 상태와 이미지 변경 상태·경로 보존, UUID·서버 ID 고유성, 잘못된 FK, 자식 존재 시 부모 물리 삭제 거부, 반복 요일 정규화 및 UTC 보존 시험을 작성한다(FR-007~008, SC-004).
- [X] T006 [P] `test/core/storage/preferences_service_test.dart`, `test/core/storage/secure_storage_service_test.dart`, `test/core/repositories/theme_repository_test.dart`에 키별 저장·읽기·삭제, 기존 값 보존, 없는 값, 저장 오류 및 테마 기본·복원·잘못된 값 처리 시험을 작성한다(FR-003,005,010).
- [X] T007 [P] `test/core/network/dio_client_test.dart`에 모의 adapter로 2xx, 비2xx, 연결 실패, 시간 초과, 취소, 미설정 주소, 잘못된 경로 및 기타 오류 분류와 부팅 시 외부 요청 없는 구성, 민감 시험 값 로그·오류 노출 0건 시험을 작성한다(FR-006,010, SC-005~006).

### 기반 구현

- [X] T008 [P] `lib/core/time/app_time.dart`에 data-model.md의 UTC/KST 공통 규칙에 따른 epoch milliseconds 변환 및 밀리초 미만 내림, 밀리초 세 자리 UTC ISO 8601 Z 입출력, 명시적 offset 검증, Asia/Seoul 날짜 구성요소 및 UTC 시작·끝 범위 계산을 구현한다(T004).
- [X] T009 [P] `lib/core/models/medicine_enums.dart`에 data-model.md의 `LocalMedicines.registrationSource`, `LocalMedicines.dosageMode`, `LocalMedicines.status`, `LocalMedicines.imageChangeState`에 따른 독립 문자열 열거형 및 안정적인 저장 키를 구현한다.
- [X] T010 [P] `lib/core/config/app_config.dart`, `lib/core/network/network_failure.dart`, `lib/core/network/safe_diagnostics.dart`에 환경별 base URL, research.md의 타임아웃, 계약의 실패 분류 및 민감 정보가 제거된 진단을 정의한다. 주소 미설정은 요청 시 처리한다(FR-006,010).
- [X] T011 [P] `lib/core/storage/preferences_service.dart`에 data-model.md §6 일반 환경 값의 키·지원 기본 값 저장/조회/삭제 계약과 환경 설정 전용 사용 범위를 구현한다(T006).
- [X] T012 [P] `lib/core/storage/secure_storage_service.dart`에 data-model.md §6 보호 대상 값의 키/문자열 값 계약, 새 앱 전용 Keychain 범위·동기화 비활성화, 지정 키 접근/삭제와 민감 정보 비노출 오류 처리를 구현한다(T002, T006).
- [X] T013 `lib/core/database/tables/local_medicines.dart`에 data-model.md §1의 `LocalMedicines.id`, `LocalMedicines.syncId`, `LocalMedicines.serverId`, `LocalMedicines.itemSeq`, `LocalMedicines.name`, `LocalMedicines.imageUrl`, `LocalMedicines.imageChangeState`, `LocalMedicines.pendingImagePath`, `LocalMedicines.registrationSource`, `LocalMedicines.dosageMode`, `LocalMedicines.totalSteps`, `LocalMedicines.currentStep`, `LocalMedicines.status`, `LocalMedicines.lastTakenAt`, `LocalMedicines.efcyQesitm`, `LocalMedicines.useMethodQesitm`, `LocalMedicines.atpnWarnQesitm`, `LocalMedicines.atpnQesitm`, `LocalMedicines.intrcQesitm`, `LocalMedicines.seQesitm`, `LocalMedicines.depositMethodQesitm`, `LocalMedicines.lastUpdatedAt`, `LocalMedicines.localRevision`, `LocalMedicines.isSynced`, `LocalMedicines.isDeleted`의 타입, 기본값, 제약 및 UTC 저장 형식을 구현한다(T008~009).
- [X] T014 [P] `lib/core/database/tables/local_medication_logs.dart`에 data-model.md §2의 `LocalMedicationLogs.id`, `LocalMedicationLogs.syncId`, `LocalMedicationLogs.serverId`, `LocalMedicationLogs.medicineSyncId`, `LocalMedicationLogs.moodScore`, `LocalMedicationLogs.sideEffectNote`, `LocalMedicationLogs.takenAt`, `LocalMedicationLogs.lastUpdatedAt`, `LocalMedicationLogs.localRevision`, `LocalMedicationLogs.isSynced`, `LocalMedicationLogs.isDeleted`의 타입, 기본값, 제약 및 FK를 구현한다(T013).
- [X] T015 [P] `lib/core/database/tables/local_medicine_reminders.dart`에 data-model.md §3의 `LocalMedicineReminders.id`, `LocalMedicineReminders.medicineSyncId`, `LocalMedicineReminders.hour`, `LocalMedicineReminders.minute`, `LocalMedicineReminders.label`, `LocalMedicineReminders.isEnabled`, `LocalMedicineReminders.repeatDays`의 타입, 기본값, 제약 및 FK를 구현한다(T013).
- [X] T016 `lib/core/database/app_database.dart` 및 `lib/core/database/app_database_owner.dart`에 NativeDatabase 연결, 새 앱 전용 DB 파일 경로, schemaVersion=1, 세 테이블 등록, data-model.md §4의 외래 키 활성화·RESTRICT 및 자식 medicineSyncId 인덱스, 실제 open 검증 및 close, 실패 연결만 재생성하는 재시도, 격리된 테스트 연결 주입을 구현하고 `dart run build_runner build`로 `lib/core/database/app_database.g.dart`를 생성한다(T013~015).
- [X] T017 `lib/core/models/local_data_validation.dart`에 data-model.md §1~4의 모델 식별자·필드 조합·요일 정규화 검증 함수를 구현한다. `LocalMedicines.syncId`, `LocalMedicines.itemSeq`, `LocalMedicines.registrationSource`, `LocalMedicines.dosageMode`, `LocalMedicines.totalSteps`, `LocalMedicines.localRevision`, `LocalMedicines.imageChangeState`, `LocalMedicines.pendingImagePath`, `LocalMedicines.isSynced`, `LocalMedicationLogs.syncId`, `LocalMedicationLogs.localRevision`, `LocalMedicineReminders.repeatDays` 규칙을 적용하고 DB 접근 없이 검증 함수로 제공한다(T016).
- [X] T018 [P] `lib/core/repositories/theme_repository.dart`에 data-model.md §6의 `테마.theme_mode` 및 서비스 계약에 따른 light/dark 복원과 저장, I/O 오류 구분을 구현한다(T011).
- [X] T019 [P] `lib/core/network/dio_client.dart`에 모의 adapter 주입, 상대 경로 요청, 2xx/비2xx 분류, 송수신 및 연결 오류 처리, close를 구현한다. 인증, 자동 재시도, 실제 API 호출 없이 서비스 계약의 입력·결과를 따른다(T010).
- [X] T020 `test/core/`의 T004~007 시험을 실행하고 성공시킨다. 생성 스키마 일관성 및 모든 민감한 로그·예외 차단을 확인하며 실패 사항은 해당 구현 파일에서 해결한다(T008~019).

**확인점**: 공통 시간 처리 및 v1 저장 기반, 환경·보안 저장소, 공통 통신 기능이 화면 없이 검증된다.

## Phase 3: 사용자 스토리 1 — 앱 시작 및 공통 화면 진입 (P1, MVP)

**목표**: 오프라인 시작, 초기화 진행·실패·재시도, 최소 화면 이동, 앱 범위 DI 및 생명주기.

**독립 시험**: 계정과 서버 없이 실행하고 검증 화면 왕복 후 기존 상태를 유지한다. 초기화 실패를 주입하여 오류 표시, 단일 재시도 및 기존 값 보존을 검증한다.

### 테스트

- [X] T021 [P] [US1] `test/core/repositories/foundation_repository_test.dart`에 로컬 준비 성공·일부 실패·성공 단계 유지 후 재시도·DB 실제 open 확인·통신 미호출·보안 저장소 접근 실패·데이터 비삭제 시험을 작성한다(FR-001,004,011).
- [X] T022 [P] [US1] `test/features/foundation/foundation_view_model_test.dart`에 initializing/ready/failed 전이, 중복 요청 합류, 정상 재시도·실패 상태, dispose 이후 안전한 처리 시험을 작성한다(FR-001,004,011).
- [X] T023 [P] [US1] `test/widget_test.dart`의 카운터 테스트를 공통 초기화·정상 진입·오류와 재시도 화면·검증 경로 왕복·잘못된 경로·공통 인스턴스 보존 확인으로 교체한다(FR-001~002,004,011).

### 구현

- [X] T024 [US1] `lib/core/repositories/foundation_repository.dart`에 ThemeRepository, SecureStorageService, AppDatabase, DioClient 준비 순서 및 초기화 결과를 구현한다. 완료된 단계를 유지하고 실패 후 재시도에서 저장값을 삭제하지 않는다(T021).
- [X] T025 [US1] `lib/features/foundation/providers/foundation_view_model.dart`에 초기화·준비·실패 상태, 단일 비동기 start/retry 및 성공한 테마 결과 전달을 구현한다(T022, T024).
- [X] T026 [P] [US1] `lib/features/foundation/screens/foundation_view.dart`에 진행·정상·오류 화면을 구현하고 재시도 및 검증 화면 이동 버튼을 연결한다. ViewModel 상태와 명령만 사용하고 민감한 오류 원문은 표시하지 않는다(T025).
- [X] T027 [P] [US1] `lib/features/foundation/screens/preview_view.dart`에 한국어 경로 검증 화면과 뒤로 가기 UI를 구현한다(T025).
- [X] T028 [US1] `lib/main.dart`에 WidgetsFlutterBinding 준비, 앱 범위 MultiProvider 및 Repository·ViewModel 생성/해제 책임, 안전한 초기화 시작, MaterialApp의 / 및 /preview 경로와 미등록 경로 안내를 통합한다. 화면 이동 중 서비스 중복 초기화를 방지한다(T024~027).
- [ ] T029 [US1] `test/core/repositories/foundation_repository_test.dart`, `test/features/foundation/foundation_view_model_test.dart`, `test/widget_test.dart`를 실행하여 독립 인수 시나리오를 확인한다. iOS 최소 화면 실행 및 오프라인 진입·경로 왕복을 확인하고 최종 반복 측정은 T043에서 수행한다(T028).

**확인점**: US1을 독립적으로 시연하고 검증할 수 있다. 업무용 홈, 계정 및 운영 API가 필요 없다.

## Phase 4: 사용자 스토리 3 — 안전하고 일관된 데이터 접근 기반 (P1)

**목표**: 선행 공통 기반을 격리된 실제 DB와 iOS 보호 저장소, 모의 통신을 통해 인수할 수 있게 한다.

**독립 시험**: 화면 진입 없이 고립된 테스트 데이터의 DB 재개방, 관계·형식 검증, 보호 저장소 왕복·삭제, 통신 오류 분류 및 한국 날짜 경계를 확인한다.

### 테스트 및 인수 통합

- [X] T030 [P] [US3] `test/core/repositories/local_data_repository_test.dart`에 Repository 경계에서 네 분류 조합의 유효·무효 입력, localRevision 양수/보존, 로그 삭제 대기·서버 확인 조합, 이미지 의도/경로 제약 및 미동기화 상태와 UTC 시각 보존, 부모와 로그·알림 관계, UUID 및 요일 정규화 시험을 작성하여 data-model.md의 모든 제약이 검증되는지 확인한다(FR-007~009).
- [X] T031 [P] [US3] `integration_test/foundation_data_test.dart`에 격리된 iOS 저장 공간에서 v1 생성·DB 재개방과 변경 버전·삭제 표시·이미지 경로 참조 보존 및 실제 Keychain 시험 키 쓰기·읽기·삭제와 별도 값 보존, 한국 자정 경계의 UTC/KST 결과를 자동 검증하는 테스트를 작성한다(FR-005,007~010, SC-004,006).
- [X] T032 [US3] `lib/core/repositories/local_data_repository.dart`에 T017의 검증 함수를 재사용하여 검증용 데이터의 저장·조회 내부 경계와 무결성 오류 처리를 구현한다. T030의 계약 테스트를 통과시키며 실제 업무 CRUD·로그 전송·동기화·이미지 파일 관리 및 전송, 조건부 서버 완료 처리, 서버 멱등성 구현은 추가하지 않는다(T016~017, T030).
- [X] T033 [US3] `test/core/repositories/local_data_repository_test.dart`, `test/core/database/app_database_test.dart`, `test/core/storage/secure_storage_service_test.dart`, `test/core/network/dio_client_test.dart`, `test/core/time/app_time_test.dart`를 실행하여 독립 시험을 통과시킨다.
- [X] T034 [US3] `integration_test/foundation_data_test.dart`를 iOS 환경에서 실행하여 실제 DB 및 Keychain 사용, 테스트 키 격리, 변경 버전·삭제 상태·이미지 의도와 참조 재개방 보존 및 기존 앱 데이터 이관 0건을 검증한다. quickstart.md의 두 기기 시간대 검증 절차에 따라 Asia/Seoul 및 America/Los_Angeles 환경에서 자정 전후 결과를 비교하고 실제 시간대 및 실행 결과를 기록한다. 테스트 데이터와 리소스만 정리하고 기존 사용 값을 삭제하지 않는다(T031~033).

**확인점**: US3는 계정이나 업무 화면 없이 독립적으로 검증되며, 초기 스키마와 실제 플러그인 사용이 확인된다.

## Phase 5: 사용자 스토리 2 — 공통 테마와 환경 설정 유지 (P2)

**목표**: 밝은·어두운 공통 테마의 직접 전환, 일관된 적용과 재실행 복원, 저장 오류 처리.

**독립 시험**: ThemeRepository 시험 대역과 화면에서 전환·실패·재실행을 검증하고 화면 왕복 중 선택값이 유지되는지 확인한다.

### 테스트

- [X] T035 [P] [US2] `test/features/foundation/theme_view_model_test.dart`에 테마 기본값·복원, 변경 성공 시 확정 상태 반영, I/O 실패 시 이전 상태 유지 및 실패 안내 상태 시험을 작성한다(FR-003,005).
- [X] T036 [P] [US2] `test/features/foundation/theme_widget_test.dart`에 기본 화면 테마 전환·검증 화면 적용·경로 복귀·앱 재생성 시 설정 복원·잘못된 값의 대체 처리·한국어 접근 가능한 컨트롤 시험을 작성한다(SC-003).

### 구현

- [X] T037 [P] [US2] `lib/core/theme/app_theme.dart`에 공통 밝은·어두운 ThemeData와 일관된 텍스트·색상·주요 UI 표시 규칙을 구현한다.
- [X] T038 [P] [US2] `lib/features/foundation/providers/theme_view_model.dart`에 ThemeRepository를 사용한 초기 테마 결과 반영·저장·실패 처리 및 상태 관리를 구현한다(T035, T018).
- [X] T039 [US2] `lib/main.dart`에 앱 범위 ThemeViewModel 및 두 ThemeData를 연결하고 초기화에서 반환된 테마를 일관되게 적용한다. 테마 변경 시 DB·통신·라우팅 상태가 재생성되지 않도록 한다(T037~038, T028).
- [X] T040 [US2] `lib/features/foundation/screens/foundation_view.dart`, `lib/features/foundation/screens/preview_view.dart`에 테마 상태 및 전환 컨트롤, 저장 실패 안내를 통합하고 검증 화면은 공통 스타일을 사용하도록 한다(T039).
- [X] T041 [US2] `test/features/foundation/theme_view_model_test.dart`, `test/features/foundation/theme_widget_test.dart`, `test/core/repositories/theme_repository_test.dart` 및 `test/widget_test.dart`를 실행하여 US2의 독립 시험과 US1 회귀를 확인한다(T040).

**확인점**: 공통 화면에서 테마 전환 및 진입·복귀가 가능하고 유효한 설정이 영속화된다. 완성된 설정 메뉴는 후속 범위다.

## Phase 6: 통합 검증 및 공통 품질 확인

**목적**: 분석·테스트와 iOS 인수 결과를 근거로 이번 단계의 완료 여부를 판단한다.

- [ ] T042 `integration_test/foundation_test.dart`에 실제 iOS 앱 루트 초기화, 최소 진입 화면 이동·복귀 및 실제 환경 설정을 사용한 테마 전환/복원 통합 시험을 작성하고 iOS에서 실행한다(T029, T034, T041).
- [ ] T043 `specs/001-app-foundation/quickstart.md`의 측정 절차에 따라 동일 iOS 환경에서 온라인 5회·오프라인 5회 시작, 9회 이상 5초 내 준비 완료, 밝은/어두운 테마 각각 3회 재실행을 측정하고 기기·빌드 모드·시험 결과를 이 문서의 검증 기록에 남긴다(SC-001~003).
- [ ] T044 `lib/`, `test/`, `integration_test/` 및 `ios/Runner/`의 변경 범위에서 보호 정보 로그 노출, ViewModel/Repository 역할 분리, 데이터·통신 오류의 성공 오인 및 제외 기능 추가 여부를 검토하고 관련 테스트로 확인한다(FR-004,010,011).
- [ ] T045 `lib/core/database/app_database.dart` 기준으로 `dart run build_runner build` 재실행 후 생성 코드 일관성을 검증하며 `lib/`, `test/`, `integration_test/`의 수정 Dart 파일을 포맷하고 `flutter analyze`, `flutter test` 전체를 통과시킨다(T042, T044).
- [ ] T046 `specs/001-app-foundation/tasks.md`와 `quickstart.md`를 대조하여 SC-001~006 및 FR-001~011의 검증 결과를 확인하고 실행 성공, 실패, 실행 불가를 증거와 함께 기록한다. 실제 검증되지 않은 작업은 체크하지 않고 완료로 표시하지 않는다(T034, T041~045).

## 의존관계 및 실행 순서

```mermaid
flowchart TD
  S[Phase 1 설정] --> F[Phase 2 선행 기반]
  F --> U1[Phase 3 US1 P1]
  F --> U3[Phase 4 US3 P1]
  U1 --> U2[Phase 5 US2 P2]
  F --> U2
  U1 --> V[Phase 6 통합 검증]
  U3 --> V
  U2 --> V
```

- Phase 1: T001 후 T002, T003 병행.
- Phase 2: T004~007 테스트는 서로 독립적이다. 이후 T008~012 병행, T013 완료 후 T014~015 병행, T016 → T017 순서. T018은 T011, T019는 T010 완료 후 각각 독립 실행한다. T020은 기반 전체 완료 후 실행한다.
- US1과 US3는 기반 완료 후 순차 또는 병행 가능하다. US3는 US1 화면에 의존하지 않는다.
- US2는 테마 로직 테스트와 ThemeData/ThemeViewModel 구현을 독립 진행할 수 있다. 실제 화면 통합은 US1의 DI·경로·화면에 의존한다.
- Phase 6은 모든 스토리 완료 후 진행한다. 시험 미통과나 환경 제약을 해소하기 전에 완료 판정하지 않는다.
- 같은 파일을 수정하는 작업은 직렬 진행한다. 테스트 대역과 소스의 계약은 먼저 합의한다.

## 스토리별 병행 예시

| 스토리 | 병행 가능 작업 | 합류 작업 |
| --- | --- | --- |
| US1 | T021, T022, T023 테스트 작성 및 T025 이후 T026, T027 화면 구현 | T028 루트 통합 → T029 |
| US3 | T030 Repository 테스트, T031 iOS 데이터 통합 테스트 | T032 데이터 접근 Repository 구현 → T033, T034 검증 |
| US2 | T035, T036 테스트 작성, T037, T038 구현 | T039, T040 통합 → T041 |

## 구현 전략

1. **MVP**: Phase 1~3까지 완료하여 공통 앱의 오프라인 진입, 실패·재시도, 기본 UI 경로를 시연한다.
2. **공통 데이터 검증**: Phase 4를 완료하여 스키마 v1 및 실제 iOS 보안 저장소의 안정성을 확인한다.
3. **공통 UI 상태 완성**: Phase 5를 완료하여 직접 테마 전환 및 복원을 검증한다.
4. **최종 인수**: Phase 6에서 모든 성공 기준 및 헌법의 분석·테스트 요구를 검증한다.

### 요구사항 추적표

| 요구사항 | 주요 구현 및 검증 작업 |
| --- | --- |
| FR-001 | T021~029, T042~043 |
| FR-002 | T023, T026~029, T042 |
| FR-003 | T006, T018, T035~043 |
| FR-004 | T021~025, T028, T039, T044 |
| FR-005 | T006, T011~012, T018, T031, T034, T038 |
| FR-006 | T007, T010, T019, T021, T033 |
| FR-007 | T005, T013~016, T031, T034, T045 |
| FR-008 | T005, T009, T013~017, T030~034 |
| FR-009 | T004, T008, T013~017, T030, T033 |
| FR-010 | T006~007, T010, T012, T019, T031~034, T044 |
| FR-011 | T021~029, T042, T044 |

### 현재 검증 기록

2026-12-31 작업 중단 시점 기록.

- 완료 표시: 40/46. 전체 자동화 테스트 16개 통과(후속 보완 전 결과). Drift 생성 성공, 동일 SDK AOT 분석 서버를 사용한 Flutter 분석 및 Dart 분석 문제 0건.
- iOS 데이터·Keychain 통합 시험 통과(KST +09:00, PST -08:00), 초기 iOS 화면 이동·테마 변경 시험 통과.
- 최신 테마 재실행 시험 실패: dark 복원을 기대했으나 light로 진입했다. T042와 T043을 미완료로 유지한다. 시험 반복을 중단했고 원인 수정을 하지 않았다.
- 미완료: T029 실제 오프라인 인수 시험, T042~043 테마 복원·시작 시간 측정, T044 공통 품질 검토, T045 최종 생성·분석·전체 테스트, T046 최종 인수 확인. 기본 flutter analyze는 SDK 분석 서버 파일 누락으로 실행 실패했으며 호환 경로에서 통과했다.
- 사용자 요청에 따라 추가 검증 없이 중단했다.
