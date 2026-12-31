# 데이터 모델 및 스키마 v1

명세 FR-005,007~009 및 헌법 v1.0.1 기준이다. DB 파일은 새 앱 전용 문서 디렉터리에 생성하며 `schemaVersion=1`이다. 초기 테이블은 모두 비어 있다. `old_app`의 파일을 읽거나 이관하지 않는다.

## 1. 개인 약 (LocalMedicines)

| 필드 | 논리 타입/저장 형식 | 제약 |
| --- | --- | --- |
| id | 정수 | DB 자동 증가 기본키 |
| syncId | 문자열 UUID v4 | 필수, 고유, 생성 후 불변 |
| serverId | 문자열 | 선택, 값 존재 시 고유, 서버 미등록은 null |
| itemSeq | 문자열 | 검색 등록은 비어 있지 않은 값, 직접 등록은 null |
| name | 문자열 | 필수, 공백만 허용하지 않음 |
| imageUrl | 문자열 | 선택, 마지막 서버 반영이 확인된 이미지 참조. 확인된 이미지가 없으면 null |
| imageChangeState | 문자열 열거형 | none(기본, 변경 없음), upsert(추가·교체), delete(삭제) |
| pendingImagePath | 문자열 | upsert일 때 필수(앱 전용 영속 저장소의 파일 참조), none/delete일 때 null |
| registrationSource | 문자열 열거형 | catalog, custom |
| dosageMode | 문자열 열거형 | targetCount, ongoing |
| totalSteps | 정수 | targetCount는 양의 정수, ongoing은 null |
| currentStep | 정수 | 기본 0, 0 이상 |
| status | 문자열 열거형 | active(기본), completed, archived |
| lastTakenAt | UTC 절대 시각 | 선택 |
| efcyQesitm, useMethodQesitm, atpnWarnQesitm, atpnQesitm, intrcQesitm, seQesitm, depositMethodQesitm | 문자열 | 선택, 공통 약 상세 표현 |
| lastUpdatedAt | UTC 절대 시각 | 필수 |
| localRevision | 정수 | 기본 1, 1 이상, 같은 행에서 단조 증가 |
| isSynced | 불리언 | 기본 false |
| isDeleted | 불리언 | 기본 false |

기존 앱은 목표 횟수와 제품 번호에 따라 하나의 medicineType을 서로 다르게 결정했다. 새 모델은 사용자가 확정한 독립 분류 2개를 사용한다. 문자열 열거형은 선언 순서가 변경되어도 DB 의미를 유지한다.

| 출처 | 복용 방식 | itemSeq | totalSteps |
| --- | --- | --- | --- |
| catalog | targetCount | 필수 | 양수 |
| catalog | ongoing | 필수 | null |
| custom | targetCount | null | 양수 |
| custom | ongoing | null | null |

제품 번호는 여러 개인 약 레코드가 공유할 수 있다. 중복 등록 제한 정책은 이후 등록 기능에서 결정한다. currentStep 상한과 자동 복용 종료는 복용 업무 규칙이므로 이 단계에서 강제하지 않는다.

## 2. 복용 기록 (LocalMedicationLogs)

| 필드 | 논리 타입/저장 형식 | 제약 |
| --- | --- | --- |
| id | 정수 | 자동 증가 PK |
| syncId | 문자열 UUID v4 | 필수, 고유, 불변 |
| serverId | 문자열 | 선택, 값 존재 시 고유 |
| medicineSyncId | 문자열 | 필수, 부모 약 syncId 참조 |
| moodScore | 정수 | 1~5 (기존 UI의 5단계 범위) |
| sideEffectNote | 문자열 | 선택 |
| takenAt | UTC 절대 시각 | 필수 |
| lastUpdatedAt | UTC 절대 시각 | 필수 |
| localRevision | 정수 | 기본 1, 1 이상, 같은 행에서 단조 증가 |
| isSynced | 불리언 | 기본 false |
| isDeleted | 불리언 | 기본 false |

## 3. 알림 설정 (LocalMedicineReminders)

| 필드 | 논리 타입/저장 형식 | 제약 |
| --- | --- | --- |
| id | 정수 | 자동 증가 PK |
| medicineSyncId | 문자열 | 필수, 부모 약 syncId 참조 |
| hour | 정수 | 0~23 |
| minute | 정수 | 0~59 |
| label | 문자열 | 선택 |
| isEnabled | 불리언 | 기본 true |
| repeatDays | 정규화한 요일 집합의 CSV | 1=월~7=일, 비어 있지 않음, 정렬·중복 제거 후 저장, 기본 1,2,3,4,5,6,7 |

알림의 시간·요일은 한국 표준시의 반복 예약 규칙이다. 절대 시각으로 변환해 저장하지 않는다. 운영체제 알림 예약은 후속 범위다.

## 4. 관계와 상태

```mermaid
erDiagram
    LocalMedicines ||--o{ LocalMedicationLogs : "syncId → medicineSyncId"
    LocalMedicines ||--o{ LocalMedicineReminders : "syncId → medicineSyncId"
```

- 모든 DB 연결에서 외래 키 제약을 활성화한다. 자식 참조 및 부모 조회를 위해 medicineSyncId 인덱스를 둔다.
- 부모 삭제에는 RESTRICT를 사용한다. 기존 앱의 cascade와 다르게 의도하지 않은 자식 물리 삭제를 방지한다. 후속 삭제 기능에서 서버 확인 후 명시적으로 자식·부모 삭제를 트랜잭션 처리할 수 있다.
- 복용 상태와 삭제 표시는 별개다. 초기 active, 미전송, 미삭제 상태를 저장할 수 있다. 변경 버전과 이미지 및 삭제 상태 규칙은 아래에서 정의하며 실제 전송 확인 및 충돌 처리 로직은 후속 단계에서 구현한다.
- 논리 식별자는 기기 PK나 서버 ID의 변화와 무관하게 유지한다. 기본 제약은 데이터베이스에서도 적용하고 항목 간 조합·형식 검증은 공통 데이터 접근 경계에서 수행한다.
- 직접 업무 기록을 저장하는 공개 기능은 추가하지 않는다. 테스트 fixture에서 네 가지 분류 조합, 기본값, 선택 필드, 중복 UUID·serverId, 잘못된 부모 참조 및 물리 삭제 제약을 검증한다.

### 약·복용 기록의 수정 버전과 전송 상태

- 새 로컬 약과 로그는 localRevision=1, isSynced=false, isDeleted=false로 생성한다. 이후 로컬의 실질적 변경(수정·삭제·약 이미지 변경) 시 같은 트랜잭션에서 localRevision을 1 증가시키고 lastUpdatedAt을 갱신하며 isSynced=false로 기록한다. 단순 조회, 실패한 전송의 재시도 및 서버 ID 기록만으로 변경 버전을 증가시키지 않는다.
- 후속 동기화에서는 전송 시작 시 대상 syncId, localRevision, 작업 종류와 전송 내용의 스냅샷을 확보한다. 해당 작업의 서버 성공이 확인되고 전송 시작 localRevision과 현재 저장된 localRevision이 동일할 때만 원자적 조건부 업데이트로 isSynced=true를 설정한다. 이전 응답이 새로운 변경 상태·삭제 표시·이미지 의도를 덮어쓰거나 초기화해서는 안 된다. 실패·인증 오류·응답 유실은 계속 미동기화 상태로 남긴다.
- 생성 요청의 응답이 유실되었거나 늦게 도착해도 같은 개체의 syncId를 재사용한다. 해당 syncId에 매핑되는 serverId가 확정되면 새 변경을 덮어쓰지 않고 식별자만 연결할 수 있다. 기존 연결과 다른 서버 ID가 반환되는 경우 성공으로 처리하지 않고 충돌 해결을 유예한다.
- 직전 서버 응답이 확인된 뒤 수정·삭제를 처리하는 방식과 미전송 변경의 재전송·충돌 병합은 후속 동기화 기능의 책임이다. 현재 단계는 상태의 저장 구조 및 검증 규칙만 제공한다.

| isDeleted | isSynced | 의미 | 후속 동기화 처리 |
| --- | --- | --- | --- |
| false | false | 활성/종료 상태의 미전송 생성·수정 | serverId 존재 시 PUT 등 수정, 없으면 원래 syncId로 생성 재전송 또는 서버 매핑 확인 |
| false | true | 현재 변경 버전 반영 확인 | 전송 대상에서 제외 |
| true | false | 삭제 표시 전송 대기 | 삭제 요청 또는 서버 삭제 확인을 재시도 |
| true | true | 현재 삭제 버전의 서버 확인 완료 | 삭제 재전송 대상에서 제외, 후속 정리 정책에 따라 물리 삭제 가능 |

이 조합은 약 및 로그 삭제 표시의 전송 대기와 서버 확인 상태를 구분할 수 있다. 로그에 serverId가 없더라도 이전 생성 요청의 응답 유실 가능성이 있다. 이 경우 단순히 미등록으로 판단하여 물리 삭제하거나 삭제 확인 완료로 바꾸지 않는다. 후속 서버 계약에서 syncId 기반 조회 또는 삭제 확인으로 서버 반영 여부를 확정한 뒤 최신 localRevision에 대한 삭제 확인을 기록한다. 서버 삭제 확인 전 물리 삭제는 금지하며 부모 약의 물리 삭제도 미확인 자식 변경을 유실하지 않아야 한다.

### 약 이미지 변경 의도

| imageChangeState | pendingImagePath | 의미 및 화면용 이미지 선택 |
| --- | --- | --- |
| none | null | 미전송 이미지 의도 없음. imageUrl 사용 |
| upsert | 비어 있지 않은 영속 파일 참조 | 미전송 추가·교체. pendingImagePath가 가리키는 로컬 이미지 사용 |
| delete | null | 미전송 삭제. 기존 imageUrl이 존재해도 표시하지 않음 |

- upsert 또는 delete는 isSynced=false 상태를 요구한다. 반대로 none은 다른 필드의 미전송 상태와 함께 존재할 수 있다.
- 후속 이미지 편집 기능에서는 선택 파일을 앱 전용 영속 저장소에 복사해 재시작 후에도 접근 가능한 앱 내부 상대 경로를 확보한 후 변경 버전·상태·경로를 한 로컬 트랜잭션으로 기록한다. 임시 캐시 파일이나 존재하지 않는 파일을 영구 경로로 간주하지 않는다. 파일 저장 실패 시 기존 의도와 경로를 유지하고 오류로 처리한다.
- 이미지 삭제는 단순히 imageUrl을 null로 변경해서 나타내지 않는다. delete 상태로 보존한다. imageUrl은 마지막 서버 확인 참조로 유지한다.
- 후속 이미지 전송의 성공 응답이 전송 시작 localRevision과 현재 버전에 일치할 때만 확인된 imageUrl을 갱신하고 imageChangeState=none, pendingImagePath=null로 정리할 수 있다. 다른 미전송 변경이 남은 경우 isSynced=false를 유지한다.
- 교체·삭제 과정에서 이전 파일을 정리할 때는 현재 미전송 변경 또는 진행 중 요청에서 더 이상 참조하지 않는지 확인한다. 파일 부재, 전송 실패 또는 오래된 응답으로 새 의도를 지우지 않는다.

### 생성 재전송의 서버 계약 (후속 동기화 기능)

- 생성 요청의 멱등성 식별자는 약/로그 각각의 기존 syncId다. 이번 v1에는 별도 요청 ID, 작업 큐 테이블 또는 전송 시각 필드를 추가하지 않는다.
- 서버는 동일 계정·개체 유형·syncId의 생성 재요청을 하나의 개체에 연결하고 동일한 serverId를 반환하는 계약을 제공해야 한다. 이때 중복 로그 생성·복용 횟수 집계가 발생해서는 안 된다.
- 생성을 최초로 보낸 뒤 로컬 값이 바뀐 경우 동일 syncId를 이용해 기존 생성 결과를 먼저 확인/복구하고 최신 변경을 별도 수정 또는 삭제 요청으로 전달하는 방식을 후속 명세에서 확정한다. 삭제 확인, syncId 조회, 응답 유실, 멀티기기 충돌과 수정·삭제 재전송의 멱등성은 서버 계약 및 동기화 구현 시 검증한다.
- 별도 변경 요청 ID는 syncId, localRevision 및 서버 계약으로 안전한 재전송을 달성할 수 없다는 구체적 근거가 확인되는 경우에만 후속 설계에서 필요성을 설명하고 추가한다.

## 5. UTC/KST 공통 규칙

절대 시각은 UTC epoch milliseconds 정수로 저장하고 Dart에서 UTC DateTime으로 복원한다. 공통 정밀도는 밀리초로 통일한다. 입력의 epoch microseconds를 1000으로 나눈 값의 내림(floor)을 사용하여 밀리초 미만을 제거하며 반올림하지 않는다. 예를 들어 2026-12-31T14:59:59.999999Z는 2026-12-31T14:59:59.999Z로 정규화하고, Unix epoch 이전 -1μs는 -1ms로 정규화한다. 저장 및 전송에 동일한 정규화 값을 사용하며 전송 문자열은 밀리초 세 자리의 UTC ISO 8601과 Z 접미사를 사용한다. 오프셋이 있는 입력은 UTC로 변환한 후 동일한 정밀도 규칙을 적용한다. 왕복 검증은 정규화된 순간 기준이다. 시간대가 없는 외부 절대 시각 문자열은 오류로 처리한다. 기존 서버의 시간대 없는 응답 해석은 실제 API 통합 시 명세를 통해 정한다.

표시와 날짜 경계는 `Asia/Seoul`의 날짜·시간 구성요소로 계산한다. 한국 날짜 2027-01-01의 시작은 2026-12-31T15:00:00Z다. 한국 날짜 하루의 범위는 해당 날짜 시작(포함)부터 다음 날짜 시작(미포함)까지의 UTC 순간이다. Asia/Seoul과 America/Los_Angeles로 기기 시간대를 각각 설정한 iOS 검증 환경에서 동일한 자정 전후 입력의 UTC 저장값, ISO 8601 전송값, 한국 날짜 및 날짜 범위를 비교한다. 상세 절차는 [quickstart.md](quickstart.md)를 따른다.

## 6. 별도 저장소

| 개체 | 타입·키 | 규칙 |
| --- | --- | --- |
| 테마 | theme_mode, light/dark | 미설정·잘못된 값은 light. 저장 후 재실행 복원 |
| 일반 환경 값 | 이름 있는 키, 지원하는 기본 값 | 환경 설정만 저장, 개인 건강정보 및 인증 정보 미포함 |
| 보호 대상 값 | 키/문자열 값 | 운영체제 보호 저장소 사용, 없는 키 조회 null, 삭제는 지정 키 범위, 자동 전체 삭제 없음 |

실제 계정 정보나 동기화 체크포인트는 이 단계에서 저장하지 않는다. 통신 설정은 빌드 환경별로 주입하며 실제 운영 서버 주소나 API 키를 이 문서에 포함하지 않는다.
