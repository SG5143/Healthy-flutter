# 구현 계획: 앱 공통 기반

**기능 식별자**: `001-app-foundation` | **Git 브랜치**: `main` | **작성일**: 2026-12-31 | **명세**: [spec.md](spec.md)

## 요약

구현 순서 1번의 공통 기반을 확립한다. iOS에서 네트워크와 계정에 의존하지 않는 앱 초기화, 최소 진입 화면의 테마 전환·검증 화면 왕복, 공통 의존성 주입, 환경 및 보안 저장, 공통 서버 통신, Drift v1의 빈 데이터 구조, UTC/KST 처리 기능을 구현한다. 개인 약의 등록 출처와 복용 방식은 독립 필드로 설계한다. 약·로그 localRevision과 삭제 전송 상태, 약 imageChangeState 및 pendingImagePath를 v1 스키마에 포함한다. 생성 재전송은 syncId를 재사용하는 서버 계약으로 정의하고 실제 전송 기능은 후속 단계로 유예한다. 후속 업무 기능은 명세의 범위 경계에 따라 제외한다.

## 기술적 배경

| 항목 | 결정 |
| --- | --- |
| 언어·버전 | Flutter, Dart SDK ^3.11.4 (현재 pubspec 제약 유지) |
| 주요 의존성 | Provider, Dio, Drift, flutter_secure_storage, shared_preferences, path_provider, path, uuid, timezone. 세부 버전 및 생성 도구는 [research.md](research.md) |
| 저장소 | 앱 전용 SQLite 스키마 v1, 일반 환경 설정, OS 보호 저장소 |
| 테스트 | flutter_test 단위·위젯·DB·모의 통신 테스트, integration_test 및 iOS 실행 인수 시험 |
| 대상 플랫폼 | iOS 우선. 현재 Xcode 프로젝트 최소 배포 대상 13.0을 기준으로 패키지 호환성 검증. Android 인수 검증은 후속 단계 |
| 프로젝트 유형 | 단일 Flutter 모바일 앱, Feature-First MVVM |
| 성능 목표 | 동일 iOS 환경 10회 시작 중 9회 이상 5초 이내 정상 진입(SC-001~002) |
| 제약 | 오프라인 시작, UTC/KST, 민감 정보 비노출, 필수 초기화 오류 표시 및 재시도. 기존 앱 v11 로컬 데이터 이관 없음 |
| 범위 | 최소 진입 화면 및 검증 화면, 3개 데이터 개체의 저장 기반, 공통 환경 및 통신 서비스. 운영 API, 인증, 약 탐색, 복용 업무, 동기화, 알림 예약 제외 |

## 헌법 검토

헌법 v1.0.1 기준으로 설계 전과 설계 후에 확인한다.

| 원칙 | 설계 전 | 설계 후 근거 |
| --- | --- | --- |
| I. 기능 중심 MVVM | 통과 | Feature-First, Provider, Drift, UI는 ViewModel을 통해 상태와 명령 사용. Repository가 서비스·DB 접근 |
| II. 오프라인 우선 저장과 재전송 | 통과 | 오프라인 초기화와 v1에 localRevision, 변경·삭제 표시, 이미지 변경 의도·경로 및 syncId 보존. 재전송 실행 및 서버 멱등성 계약은 후속 명세 범위 |
| III. 삭제 및 충돌 처리 | 통과 | 삭제 대기/서버 확인을 구분하고 전송 시작 localRevision 일치 시에만 완료 처리하는 후속 계약, 부모 물리 삭제 RESTRICT. 서버 반영 확인 전 물리 삭제 및 서버 데이터 덮어쓰기 경로 없음 |
| IV. UTC/KST | 통과 | UTC 밀리초 정규화 및 ISO 8601 Z, Asia/Seoul 날짜 계산 독립 테스트 |
| V. 정확한 동기화 결과 | 통과 | 초기화·통신·테마 저장 오류 구분. 동기화 성공 표시 및 실행 기능은 후속 단계 |
| VI. 정보 보호 | 통과 | 플랫폼 보호 저장소, 민감 정보 원문 로그 금지, 모의 값 사용, 환경별 HTTPS 서버 주소 |
| VII. 핵심 로직 검증 | 통과 | [quickstart.md](quickstart.md) 검증 설계. analyze/test 및 생성 코드 검증은 구현 단계의 완료 조건 |
| 기술 및 구현 제약 | 통과 | 스키마 v1, 기존 데이터 이관 없음, 생성 코드 직접 편집 금지, legacy 문서는 참고만 사용 |

설계 단계에서 헌법 위반을 확인하지 않았다. 실제 구현과 검증은 아직 수행하지 않았다.

## 프로젝트 구조

### 문서

```text
specs/001-app-foundation/
├── spec.md
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── foundation-services.md
│   └── foundation-ui.md
└── tasks.md                 # 후속 tasks 단계
```

### 소스 코드 (예정)

```text
lib/
├── main.dart
├── core/
│   ├── config/app_config.dart
│   ├── database/app_database.dart
│   ├── database/app_database_owner.dart # 실패 연결 재생성 및 앱 범위 리소스 관리
│   ├── database/tables/
│   │   ├── local_medicines.dart
│   │   ├── local_medication_logs.dart
│   │   └── local_medicine_reminders.dart
│   ├── models/               # 약 분류·상태, 공통 데이터 모델 및 변환
│   ├── network/              # DioClient, 실패 유형, 안전한 진단
│   ├── storage/              # 일반 환경 설정 및 보호 저장소 서비스
│   ├── repositories/         # 공통 초기화, 환경 설정, 로컬 데이터 접근
│   ├── time/                 # UTC/KST 변환
│   └── theme/                # 밝은·어두운 공통 ThemeData
├── features/foundation/
│   ├── providers/           # FoundationViewModel, ThemeViewModel
│   └── screens/             # 최소 진입·오류·검증 화면
└── shared/                  # 실제 필요한 공통 UI 요소만

test/
├── core/                    # 초기화, DB, 설정, 보안, 네트워크, 시간
├── features/foundation/     # ViewModel, 화면 및 라우팅
└── widget_test.dart         # 기본 카운터 테스트를 공통 진입 검증으로 교체

integration_test/
├── foundation_data_test.dart # iOS DB·Keychain·시간대 검증
└── foundation_test.dart      # iOS 앱 시작·화면 이동·테마 검증
ios/                         # 필요한 보호 저장소 설정만
```

**구조 결정**은 하나의 Flutter 앱에 공통 서비스만 core로 배치하고, 현재 화면과 상태 관리를 foundation 기능으로 묶는 방식이다. 애플리케이션 루트에서 각 서비스의 생명주기를 한 번 관리한다. 향후 기능별 Repository를 추가할 수 있도록 공통 DB 접근 규칙을 문서화한다.

## 단계별 설계

| 순서 | 작업 묶음 | 선행 및 검증 | 요구사항 |
| --- | --- | --- | --- |
| 1 | 직접 의존성 및 개발 도구, iOS 보호 저장소 설정 | SDK/패키지 풀이 확인, 생성 도구 준비 | FR-004,005,007 |
| 2 | 공통 분류 모델, UTC/KST 처리, Drift 테이블 및 초기 생성 | 새 DB v1, 무결성, 네 조합, 변경 버전·삭제 상태·이미지 의도 보존, UTC 밀리초 정규화와 iOS 두 시간대 테스트 | FR-007~009 |
| 3 | 일반 환경·보호 저장소, DioClient, 오류 모델, 안전한 로그 | 격리된 저장소·모의 통신 및 민감 값 노출 시험 | FR-005,006,010 |
| 4 | 앱 루트 Provider, Repository 및 ViewModel, 초기화·재시도 | 첫 시작·중복 초기화 방지·오프라인·실패 복구 | FR-001,004,011 |
| 5 | 공통 테마와 진입/검증 화면 및 라우팅 | 테마 영속화, 경로 오류, 왕복 상태 유지 | FR-002,003 |
| 6 | 종합 검증 | 생성 도구, 분석, 전체 테스트 및 iOS 인수 | SC-001~006 |

2와 3의 개발은 1 이후 독립적으로 진행할 수 있다. 공통 데이터 검증 함수와 DB 연결은 선행 기반에서 구현하고, 검증용 데이터 접근 Repository는 US3의 계약 테스트를 작성한 후 구현한다. 4에서 결합한다. 단계 5는 기능 검증 UI만 제공한다.

## 복잡도 추적

헌법 위반에 대한 예외 승인 항목은 없다.
