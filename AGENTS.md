# AGENTS.md

## 소통 규칙
- 응답·주석·문서·커밋 메시지는 한국어. 식별자는 영어.
- 요청과 무관한 리팩터링·의존성 추가 금지.
- 작업 전 `git status --short`로 기존 변경 보존.

## 기준
- 요구사항의 기준은 specs/. 코드와 다르면 임의로 맞추지 말고 보고.
- ../old_app 은 읽기 전용. 코드를 복사하지 않는다.
- docs/legacy/ 는 참고 자료. 데이터·동기화 작업 전 data-sync.md 확인.
- [확인 필요] 항목은 추측하지 말고 질문.

## 아키텍처
- Feature-First MVVM, Provider, Drift.
- lib/features/<feature>/, 공유는 lib/core/, lib/shared/.
- 화면은 UI만, 상태·로직은 ViewModel, 데이터 접근은 Repository.
- 인증 정보·개인정보·토큰을 로그나 응답에 노출 금지.
- 생성 파일(*.g.dart) 직접 수정 금지.

## 검증
- flutter analyze, flutter test 통과.
- Drift 변경 시: dart run build_runner build
- 실행 못 한 검증은 이유를 보고.