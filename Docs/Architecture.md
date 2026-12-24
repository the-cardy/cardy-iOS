# cardy iOS 아키텍처

cardy는 단일 앱 타깃에서 Clean Architecture와 MVVM을 사용합니다. 앱 소스는 계층별로 나누고, Presentation 안에서 화면을 기능별로 묶습니다. 처음 기여하는 팀원은 아래 카드 추가 흐름을 따라가며 각 계층이 맡는 일을 확인할 수 있습니다.

## 계층과 의존성

| 위치 | 책임 |
| --- | --- |
| `App/` | 앱 진입점. 실제 Repository를 생성하고 루트 화면에 전달합니다. |
| `Presentation/<기능>/` | View가 화면과 전환을 담당하고, `@Observable` ViewModel이 조회와 화면 상태를 관리합니다. |
| `Domain/` | `Card` 같은 모델과 Repository 프로토콜을 정의합니다. |
| `Data/` | Domain 계약을 구현하고 번들 JSON이나 `UserDefaults`에 접근합니다. |
| `Resources/` | 앱에 포함되는 카탈로그, 에셋, 개인정보 매니페스트를 둡니다. |

```text
Presentation ──→ Domain ←── Data
```

화살표는 코드 의존성 방향입니다. Presentation은 Domain의 계약을 받아 사용하고, Data는 같은 계약을 구현합니다. Domain은 Presentation과 Data에 의존하지 않습니다. `App`이 두 계층을 연결하는 조립 지점입니다.

## 카드 추가 화면으로 흐름 따라가기

1. [cardyApp.swift](../cardy/cardy/App/cardyApp.swift)는 앱 번들을 사용하는 `LocalCardRepository(bundle: .main)`을 만들고 `RootView`에 전달합니다.
2. [RootView.swift](../cardy/cardy/Presentation/Root/View/RootView.swift)는 그 값을 `any CardRepository`로 받아 둡니다. 루트의 `NavigationStack`에서 **내 카드 추가** 링크를 누르면, 같은 Repository를 생성자로 주입해 `AddCardViewModel`을 만들고 화면에 전달합니다. 복귀는 SwiftUI 기본 뒤로 가기 동작을 따릅니다.
3. [AddCardView.swift](../cardy/cardy/Presentation/AddCard/View/AddCardView.swift)는 받은 ViewModel을 `@State`로 유지하고, 화면이 나타날 때 `.task`에서 `loadCards()`를 호출합니다.
4. [AddCardViewModel.swift](../cardy/cardy/Presentation/AddCard/ViewModel/AddCardViewModel.swift)는 Domain의 [CardRepository](../cardy/cardy/Domain/Repositories/CardRepository.swift)에 `fetchCards()`를 요청합니다. 성공하면 조회 결과를 `cards`에 저장하고, 실패하면 `loadFailed`를 갱신합니다. 화면 작업이 취소되면 결과를 상태에 반영하지 않습니다.
5. 런타임에는 App에서 주입한 [LocalCardRepository](../cardy/cardy/Data/Repositories/LocalCardRepository.swift)가 1차 MVP 데이터가 담긴 [CardCatalog.json](../cardy/cardy/Resources/CardCatalog.json)을 읽고 Domain의 [Card](../cardy/cardy/Domain/Models/Card.swift) 배열로 디코딩합니다. 카드 추가 화면은 제목과 조회 실패 상태를 표시하는 뼈대입니다.

## 등록 저장을 연결할 위치

카탈로그 조회와 사용자 선택 저장은 각각의 Repository가 맡습니다. [RegisteredCardRepository](../cardy/cardy/Domain/Repositories/RegisteredCardRepository.swift)는 등록된 ID 조회와 복수 등록을 정의합니다. [UserDefaultsRegisteredCardRepository](../cardy/cardy/Data/Repositories/UserDefaultsRegisteredCardRepository.swift)는 기존 순서를 유지하고 새 ID만 한 번씩 붙여 저장합니다.

등록 Repository는 구현과 유닛 테스트가 준비되어 있고, 카드 추가 화면에는 아직 연결되지 않았습니다. 복수 등록 기능을 구현할 때 App에서 저장 구현체를 구성하고 ViewModel에 Domain 프로토콜로 전달합니다. 카드 목록과 상세에 필요한 정보는 저장된 ID를 카탈로그의 카드와 연결해 가져옵니다.

## 새 화면을 추가할 때

1. `Presentation/<기능>/` 안에서 파일을 역할에 따라 `View`, `ViewModel`, `Model` 폴더에 둡니다. 기존 Domain 모델과 Repository 계약으로 필요한 동작을 표현할 수 있는지 확인합니다.
2. 화면에 필요한 Repository는 ViewModel 생성자로 주입합니다. 실제 저장·조회 구현은 Data에 두고, 실제 구현체는 App에서 구성합니다.
3. 기존 `NavigationStack`에서 화면 진입과 복귀를 연결합니다. ViewModel은 화면 상태와 사용자 행동을 처리합니다.
4. ViewModel 로직은 [생성자 주입 테스트](../cardy/cardyTests/cardyTests.swift), 카탈로그와 저장 변경은 [Repository 테스트](../cardy/cardyTests/CardRepositoryTests.swift)를 참고합니다. 화면 전환은 [카드 추가 화면 왕복 UI 테스트](../cardy/cardyUITests/cardyUITests.swift)를 참고합니다. 합성 카탈로그는 [테스트 fixture](../cardy/cardyTests/Fixtures/)에 둡니다.

첫 MVP에서는 ViewModel이 Repository에 직접 조회·저장을 요청합니다. 현재처럼 호출을 전달하는 단계만 추가하면 파일과 추적 경로가 늘어납니다. 출시 이후 여러 화면에서 공유하는 정책이나 여러 Repository를 조합하는 비즈니스 규칙이 생기면 Domain의 UseCase로 분리하는 것을 검토합니다.
