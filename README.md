# cardy-iOS
카디의 숲에서 모카라떼 한입 ☕️

cardy는 내가 등록한 카드의 혜택과 이용 조건을 한곳에서 확인하는 iOS 앱입니다.

## 개발 환경

- Xcode 27 이상과 iOS Simulator 런타임
- 최소 지원 버전 iOS 17.0
- SwiftUI, Observation(`@Observable`), Swift Concurrency, `NavigationStack`
- 단일 앱 타깃, Clean Architecture + MVVM, 생성자 의존성 주입
- 패키지 관리는 Swift Package Manager를 사용합니다. Alamofire는 서버 연동 시 적용할 라이브러리로 결정했습니다.

## 프로젝트 구조

```text
cardy/
├── cardy.xcodeproj
├── cardy/
│   ├── App/             앱 진입점과 Repository 구현체 조립
│   ├── Presentation/    기능별 View, ViewModel, SwiftUI 내비게이션
│   ├── Domain/          카드 모델과 Repository 프로토콜
│   ├── Data/            번들 카탈로그와 등록 정보 저장 구현
│   └── Resources/       앱 에셋, 출시용 카탈로그, 개인정보 매니페스트
├── cardyTests/          유닛 테스트, Stub, 합성 JSON fixture
└── cardyUITests/        화면 전환 및 앱 실행 테스트
```

`Presentation → Domain`과 `Data → Domain`으로 의존성을 둡니다. ViewModel은 Domain의 Repository 프로토콜을 생성자로 받고, `App`이 실제 구현체를 연결합니다. 첫 MVP에서는 이 경로로 직접 조회하며, 복잡한 비즈니스 규칙이 생기면 UseCase를 도입합니다.

카탈로그는 앱 번들의 `Resources/CardCatalog.json`에서 읽습니다. PM 자료가 준비되기 전까지 빈 목록을 유지합니다. 등록한 카드는 `UserDefaults`에 ID 배열로 저장하며, 등록 순서와 중복 처리를 Repository에서 관리합니다. 합성 데이터는 `cardyTests/Fixtures/`에 둡니다.

## Git 컨벤션

### 이슈와 브랜치

1. 이슈에 작업 목적, 변경 범위, 완료 기준을 적습니다. 버그라면 재현 순서와 기대 동작도 남깁니다.
2. 최신 `main`을 기준으로 이슈별 작업 브랜치를 만듭니다. 브랜치 이름은 `<유형>/#<이슈 번호>` 형식입니다. 예시는 `feat/#12`, `fix/#18`, `docs/#21`입니다.
3. 작업 브랜치에서 `main`으로 PR을 엽니다. 변경 목적이 여럿이면 리뷰할 단위로 나눕니다.

### 커밋

커밋 제목은 `<유형>: <변경 요약>` 형식으로 작성합니다. 한 커밋에는 한 가지 변경 목적을 담습니다. 유형을 고를 때는 아래 예시를 참고합니다.

| 유형 | 사용 기준 | 예시 |
| --- | --- | --- |
| `feat` | 기능이나 사용자 동작 추가 | `feat: 카드사 필터 추가` |
| `fix` | 기존 동작의 오류 수정 | `fix: 카드 재등록 시 중복 저장 방지` |
| `refactor` | 동작을 유지하면서 코드 구조 변경 | `refactor: 카드 검색 상태를 ViewModel로 이동` |
| `docs` | README나 개발 가이드 수정 | `docs: 카드 데이터 관리 기준 정리` |
| `test` | 테스트 케이스나 테스트 데이터 변경 | `test: 카드 복수 등록 순서 검증` |
| `chore` | 프로젝트 설정이나 개발 도구 변경 | `chore: PR 빌드 워크플로 추가` |

### PR과 리뷰

- 제목에 변경 요약을 적고, 본문에 관련 이슈, 변경 이유, 확인한 결과를 남깁니다. 예를 들어 `카드사 필터 추가` PR에는 `관련 이슈 #12`를 연결하고, 검색어와 필터가 함께 적용되는지 확인한 결과를 적습니다.
- 빌드 및 테스트 통과 여부와 검증 환경을 기록합니다. 실행하지 못한 항목이 있으면 사유를 남깁니다. UI 변경에는 확인한 기기와 스크린샷 또는 영상을 첨부합니다.
- 팀원 한 명 이상에게 리뷰를 받은 뒤 병합합니다. 리뷰에서는 사용자 흐름, 데이터가 없거나 조회에 실패했을 때의 동작, 계층 간 의존성, 검증 결과를 확인합니다.
- 이슈·PR 템플릿과 라벨의 세부 형식은 GitHub 협업 설정 단계에서 정합니다.

## 코드 컨벤션

| 대상 | 기준 | 예시 |
| --- | --- | --- |
| 타입과 파일 | 타입은 `UpperCamelCase`로 쓰고, 주 타입 이름을 파일 이름으로 사용합니다. | `Card.swift`, `LocalCardRepository.swift` |
| 화면과 화면 상태 | 기능별로 View와 ViewModel을 같은 폴더에 두고 역할을 이름에 표시합니다. | `Presentation/AddCard/AddCardView.swift`, `AddCardViewModel.swift` |
| 프로퍼티·함수·enum case | `lowerCamelCase`로 쓰고 동작이나 의미가 드러나는 이름을 사용합니다. | `loadCards()`, `loadFailed`, `registerCards(ids:)` |
| 유닛 테스트 | 테스트 대상이나 역할이 드러나는 파일 이름과, 검증할 동작이 드러나는 테스트 이름을 사용합니다. | `CardRepositoryTests.swift`, `decodesCatalogFieldsAndOptionalBenefitDetails()` |

- **View**는 상태를 그리며 사용자 입력을 ViewModel에 전달합니다. 화면 전환은 View에서 기존 `NavigationStack`을 활용해 처리합니다.
- **ViewModel**은 `@Observable`을 사용하고 Domain의 Repository 프로토콜을 생성자로 받습니다. 조회 결과와 화면 상태를 관리하고, View가 읽기만 하는 값은 `private(set)`을 사용합니다.
- **App과 Data**는 각각 실제 의존성 조립과 저장·조회 구현을 맡습니다. 번들 JSON과 `UserDefaults` 접근은 Data에 두며, ViewModel에는 카드 모델과 Repository 계약을 전달합니다.
- **비동기 작업**에는 `async/await`를 사용합니다. 화면에서 시작한 작업은 화면이 사라질 때의 취소를 고려하고, 카드 ID를 등록할 때는 기존 순서와 중복 처리 규칙을 유지합니다.
- **테스트 데이터**는 테스트 타깃에 둡니다. 조회·저장 변경에는 Swift Testing으로 정상 경로와 관련 예외를 검증하고, 화면 전환 변경에는 기존 UI 테스트 흐름을 확인합니다.

실행·테스트 절차와 에이전트 작업·리뷰 기준은 [AGENTS.md](AGENTS.md)를 참고합니다.
