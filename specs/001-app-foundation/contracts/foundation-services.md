# 공통 기반 서비스 계약

아래 명칭 및 형태는 구현 계획상의 호출 경계다. 실제 전체 메서드 구현이나 서버 API 계약은 후속 구현에서 작성한다. 공통 인터페이스는 화면에 직접 노출되지 않고 Repository 또는 ViewModel을 경유한다.

| 계약 | 입력 | 결과 및 실패 조건 |
| --- | --- | --- |
| FoundationRepository.initialize() | 없음 | 테마·보호 저장소 준비, DB 실제 open 확인 및 통신 설정 완료 후 준비 결과. 실패 시 안전한 오류 분류 |
| FoundationViewModel.start()/retry() | 없음 | initializing/ready/failed 상태 및 단일 초기화 실행. 중복 요청은 이미 진행 중인 작업에 합류 |
| ThemeRepository.load() | 없음 | light 또는 dark, 설정 없음/잘못된 값은 light, I/O 오류는 실패 |
| ThemeRepository.save(mode) | 유효한 light/dark | 영속화 성공 또는 실패 |
| ThemeViewModel.setMode(mode) | 테마 모드 | 저장 성공 후 확정 상태 변경, 실패 시 기존값 유지 |
| PreferencesService read/write/remove | 키 및 지원되는 일반 값 | 조회 값 또는 null, 쓰기·삭제 성공 여부 또는 안전한 오류 |
| SecureStorageService read/write/delete | 지정 키 및 문자열 값 | 없는 값은 null, 성공 또는 안전한 오류, 값 미로깅 |
| AppDatabase.open/close | 새 앱 전용 DB 경로 또는 격리된 테스트 DB | v1 스키마 및 FK 활성화, 실패 시 오류. 임의 초기화 금지 |
| 공통 데이터 접근 | 검증용 모델 및 부모 식별자 | 타입·관계 검증, 무결성 오류. 모델과 제약은 [data-model.md](../data-model.md) |
| DioClient.request | 메서드, 상대 경로, 선택적 요청 자료·쿼리 | 2xx 성공 응답 또는 아래 오류 구분 |
| 공통 시각 기능 | DateTime, 명시적 시간대 포함 문자열, 한국 날짜 | UTC DB 값, UTC 문자열, 한국 표시/날짜 범위, 잘못된 외부 형식 오류 |

## 초기화 순서 및 생명주기

1. main은 binding 준비 후 앱 루트와 Provider를 구성한다.
2. FoundationViewModel이 FoundationRepository에 초기화를 요청한다.
3. Repository가 로컬 설정·보호 저장소·DB 준비를 수행한다. 테스트 쿼리로 DB 열기를 확인하고 theme 결과를 반환한다. 통신 서비스는 설정만 준비한다.
4. 성공한 단계는 동일 앱 인스턴스에서 중복 초기화하지 않는다. 실패한 단계와 이후 필수 작업을 재시도할 수 있어야 한다. 실패 후 데이터 파일·저장 키를 임의로 삭제하지 않는다.
5. 앱 범위 소유자가 DB와 Dio 리소스를 해제하고 ViewModel의 ChangeNotifier 생명주기를 관리한다. 테스트도 사용 후 닫는다.

## 통신 결과 규칙

| 상황 | 분류 |
| --- | --- |
| HTTP 200~299 | success (응답 상태와 데이터), 업무 성공 판정은 이후 Repository의 API 계약에 따른다 |
| 비2xx | httpFailure (상태 코드) |
| 연결 실패 | connectionFailure |
| 연결·송신·수신 시간 초과 | timeoutFailure |
| 요청 취소 | cancelled |
| base URL 미설정 또는 잘못된 요청 경로 | configurationFailure |
| 기타 예외 또는 해석 오류 | unexpectedFailure |

환경별 주소는 빌드 설정을 통해 제공한다. 운영 요청은 HTTPS를 기준으로 하며 시험은 주입한 모의 adapter로 수행한다. 상대 경로를 사용하고 다른 호스트의 임의 절대 URL을 전달하지 않는다. API 인증 정보나 자동 재시도, 서버 데이터 동기화는 포함하지 않는다.

진단에는 승인된 오류 종류와 상태 코드 등 민감 정보 없는 값만 포함한다. 전체 URL, 헤더, 쿠키, 본문, 저장 값, 원본 예외 문자열 및 stack trace의 민감 내용을 기록·노출하지 않는다.

## 후속 동기화와 이미지 변경 계약

- v1에서 약·복용 기록의 localRevision(초기 1), 삭제·동기화 표시 및 약 imageChangeState/pendingImagePath를 보존한다.
- 후속 전송 시 기존 syncId를 생성 멱등성 식별자로 사용한다. 성공 응답이 시작 시점의 localRevision과 현재 버전에 일치할 때만 해당 변경을 완료 처리한다. 삭제 대기는 isDeleted=true/isSynced=false, 삭제 확인은 true/true다.
- imageChangeState=upsert이면 영속 파일 참조가 필수이고 none/delete이면 pendingImagePath는 null이다. 미전송 이미지 상태에는 isSynced=false가 필요하다.
- 세부 상태와 서버 확인 규칙은 [data-model.md](../data-model.md)의 관계와 상태 절을 따른다. 이 단계는 데이터 표현·검증만 구현하고 실제 서버 멱등성, 수정/삭제 재전송, 조건부 완료 처리 및 이미지 파일 관리·전송 동작은 후속 기능에서 구현한다.

## 시각 및 무결성 검증

- UTC epoch milliseconds ↔ UTC DateTime ↔ ISO 8601 Z는 data-model.md §5에서 정의한 밀리초 정규화 기준으로 동일 순간을 왕복한다. 외부 offset 입력은 UTC로 변환하고, 밀리초 미만은 내림 처리하며 반올림하지 않는다.
- 한국 날짜의 UTC 시작 및 끝(미포함)과 표시 시간은 기기 시간대와 독립적이다. iOS에서 Asia/Seoul 및 America/Los_Angeles 두 환경으로 검증한다.
- 부모가 없는 기록·알림, 중복 식별자, 잘못된 분류 조합은 실패해야 한다. 검증용 데이터 쓰기는 격리된 DB에서만 수행한다.
- 공통 기반에는 사용자 약의 실제 등록, 삭제, 복용 로그 생성 및 서버 상태 반영 인터페이스를 공개하지 않는다.
