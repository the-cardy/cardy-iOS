# cardy-iOS
카디의 숲에서 모카라떼 한입 ☕️

<br>

## 📱 프로젝트 소개

cardy는 내가 등록한 카드의 혜택과 이용 조건을 한곳에서 확인하는 iOS 앱입니다.
카드별 상세 화면에서 혜택과 유의사항을 확인할 수 있습니다.

<br>

##  iOS Developer

| [**이서영**](https://github.com/amie-lee) | [**김세령**](https://github.com/ser0kim) | [**김보영**](https://github.com/Eda3399) |
| :---: | :---: | :---: |
| <img src="Docs/Images/jessie.png" width="195" alt="이서영 프로필 이미지, 파란 카드를 든 로사"> | <img src="Docs/Images/meowth.png" width="130" alt="김세령 프로필 이미지, 파란 카드를 든 나옹"> | <img src="Docs/Images/james.png" width="160" alt="김보영 프로필 이미지, 파란 카드를 든 로이"> |
| `iOS Lead` | `iOS Developer` | `iOS Developer` |

> **우리는 카드 혜택을 접수하러 온 모켓단! 💳**<br>
> 모르고 지나친 할인도, 헷갈리는 전월 실적 조건도 cardy에서 한눈에!<br>
> 당신의 혜택이 또 날아가게 두진 않겠다!

<br>

## 🛠️ 주요 기술 및 선택 이유

- **SwiftUI · Observation** — SwiftUI로 화면을 구성하고, `@Observable`을 사용해 ViewModel의 상태 변화를 화면에 반영합니다.
- **Clean Architecture + MVVM** — 화면, 앱 로직, 데이터 저장의 책임을 분리해 각 부분을 수정하고 테스트하기 쉽게 구성합니다.
- **Alamofire · async/await** — 서버 연동 시 Alamofire를 사용해 HTTP 요청, 응답 검증, JSON 디코딩의 반복 코드를 줄입니다. Swift의 `async/await`로 비동기 요청의 실행 순서와 오류 처리 흐름을 읽기 쉽게 작성합니다.
- **SwiftLint** — 빌드 플러그인으로 팀의 Swift 코드 스타일 규칙을 검사합니다.

<br>

## 📣 Coding Convention

| 대상 | 기준 | 예시 |
| --- | --- | --- |
| 타입과 파일 | 타입은 `UpperCamelCase`로 쓰고, 주 타입 이름을 파일 이름으로 사용합니다. | `Card.swift`, `LocalCardRepository.swift` |
| 화면과 화면 상태 | 기능 폴더 안에서 View와 ViewModel을 역할별로 구분합니다. | `Presentation/AddCard/View/AddCardView.swift`, `Presentation/AddCard/ViewModel/AddCardViewModel.swift` |
| 프로퍼티·함수·enum case | `lowerCamelCase`로 쓰고 동작이나 의미가 드러나는 이름을 사용합니다. | `loadCards()`, `loadFailed`, `registerCards(ids:)` |
| 유닛 테스트 | 테스트 대상이나 역할이 드러나는 파일 이름과, 검증할 동작이 드러나는 테스트 이름을 사용합니다. | `CardRepositoryTests.swift`, `decodesCatalogFieldsAndOptionalBenefitDetails()` |

- **View**는 상태를 그리며 사용자 입력을 ViewModel에 전달합니다. 화면 전환은 View에서 기존 `NavigationStack`을 활용해 처리합니다.
- **ViewModel**은 `@Observable`을 사용하고 Domain의 Repository 프로토콜을 생성자로 받습니다. 조회 결과와 화면 상태를 관리하고, View가 읽기만 하는 값은 `private(set)`을 사용합니다.
- **App과 Data**는 각각 실제 의존성 조립과 저장·조회 구현을 맡습니다. 번들 JSON과 `UserDefaults` 접근은 Data에 두며, ViewModel에는 카드 모델과 Repository 계약을 전달합니다.
- **비동기 작업**에는 `async/await`를 사용합니다. 화면에서 시작한 작업은 화면이 사라질 때의 취소를 고려하고, 카드 ID를 등록할 때는 기존 순서와 중복 처리 규칙을 유지합니다.
- **테스트 데이터**는 테스트 타깃에 둡니다. 조회·저장 변경에는 Swift Testing으로 정상 경로와 관련 예외를 검증하고, 화면 전환 변경에는 기존 UI 테스트 흐름을 확인합니다.

<br>

## 🌱 Git Flow 전략

### 작업 유형

Linear 이슈를 만들 때 주된 작업 유형을 정합니다. Linear 이슈와 GitHub PR에는 같은 작업 유형에 해당하는 라벨을 붙이고, 제목의 작업 유형은 이모지 없이 첫 글자를 대문자로 표기합니다. 브랜치와 커밋에는 소문자 유형을 사용합니다.

| 브랜치·커밋 유형 | 이슈·PR 제목 | GitHub 라벨 | 사용 기준 |
| --- | --- | --- | --- |
| `feat` | `Feat` | ✨ Feat | 새 기능, 화면, 사용자 동작을 추가합니다. |
| `fix` | `Fix` | 🐛 Fix | 잘못된 동작이나 UI를 수정합니다. |
| `refactor` | `Refactor` | ♻️ Refactor | 사용자 동작을 유지하면서 코드 구조를 개선합니다. |
| `docs` | `Docs` | 📝 Docs | README, 기술 문서, 이슈·PR 템플릿을 수정합니다. |
| `test` | `Test` | 🧪 Test | 테스트 케이스, 검증 코드, 테스트 fixture를 추가하거나 수정합니다. |
| `chore` | `Chore` | 🔧 Chore | 프로젝트 설정, 의존성, CI 등 개발 환경을 변경합니다. |

예를 들어 카드사 필터를 처음 구현하면 `feat`, 적용된 필터가 해제되지 않는 문제를 고치면 `fix`를 사용합니다. 기능이나 버그 수정에 필요한 테스트는 해당 변경과 함께 리뷰할 수 있게 둡니다.

### Linear 이슈

- 작업을 시작하기 전에 [Linear](https://linear.app/thecardy)에서 이슈를 만들고 `CDY-123`과 같은 이슈 ID를 확인합니다.
- 제목은 `[Label] 작업 내용` 형식으로 작성합니다. 예시는 `[Feat] 카드사 필터 추가`, `[Fix] 카드 중복 등록 방지`입니다.
- `iOS` 라벨과 `iOS Labels` 그룹의 작업 유형 라벨을 붙이고 담당자를 지정합니다.
- Linear의 `[iOS] 이슈 템플릿`을 사용합니다. **📝 작업 내용**에 무엇을 왜 바꾸는지 적고, **✅ Todo**에 확인 가능한 작업 단위를 체크박스로 적습니다. 버그는 재현 순서와 실제·기대 동작을 남기고, 필요한 경우 디자인 링크나 스크린샷을 첨부합니다.

### 브랜치

- 이슈를 만든 뒤 최신 `main`에서 `<작업 유형>/<Linear 이슈 ID>` 형식으로 브랜치를 만듭니다. 예시는 `feat/CDY-123`입니다.
- PR의 기준 브랜치는 `main`, 비교 브랜치는 이슈의 작업 브랜치입니다.

```bash
git switch main
git pull --ff-only origin main
git switch -c feat/CDY-123
```

### 커밋

- 제목 형식은 `<유형>: <변경 요약>`입니다. 예시는 `feat: 카드사 필터 추가`, `fix: 복수 등록 시 중복 카드 ID 제외`입니다.
- 유형을 소문자로 쓰고, 변경 요약은 한글로 간결하게 적습니다. 상세한 배경이나 제약은 본문에 남깁니다.
- 커밋마다 리뷰할 변경 목적을 하나로 맞춥니다. 예를 들어 문서 수정과 CI 설정 변경은 각각 `docs`와 `chore` 커밋으로 나눕니다.

### PR과 리뷰

- 제목은 `[Label/Linear 이슈 ID] 작업 내용` 형식으로 작성합니다. 예시는 `[Feat/CDY-123] 카드사 필터 추가`입니다. 기존 GitHub 작업 유형 라벨과 담당자 라벨을 붙입니다.
- [PR 템플릿](.github/pull_request_template.md)의 **🔗 관련 이슈**에 `Closes CDY-123` 형식으로 이슈를 연결합니다.
- **📝 변경 내용**에 변경 이유와 범위, 빌드·테스트 결과를 적습니다. 실행하지 못한 검증은 이유를 남깁니다.
- UI 변경이 있으면 **📱 시뮬레이터** 표의 iPhone 18 Pro와 iPhone 13 mini 칸에 변경 후 화면을 첨부합니다. 각 `<img>` 태그의 `src=""`에 해당 이미지 링크를 넣습니다.
- **💬 To Reviewer**에는 특히 확인받고 싶은 동작, 결정이 필요한 부분, 검증하지 못한 부분을 적습니다.
- 작성자를 제외한 팀원 한 명 이상에게 리뷰를 요청합니다. 리뷰에서는 사용자 흐름, 빈 데이터와 실패 상황, 계층 간 의존성, 검증 결과를 확인합니다.

### 작업 흐름

1. Linear에 이슈를 만들고 작업 유형 라벨과 담당자를 지정한 뒤 이슈 ID를 확인합니다.
2. 최신 `main`에서 Linear 이슈 ID가 포함된 브랜치를 만든 뒤 작업합니다.
3. 변경 범위와 검증 결과를 확인하고 `main`으로 PR을 보냅니다. PR 본문에서 Linear 이슈를 연결합니다.
4. 팀원 한 명 이상의 리뷰를 받고 필요한 수정 사항을 반영한 뒤 병합합니다.
5. PR을 열거나 병합할 때의 상태 변경은 각 파트의 Slack 채널에서 확인합니다.

충돌이 발생해 다른 작업의 변경까지 판단해야 한다면 관련 팀원과 리드에게 공유합니다. 에이전트는 사용자 확인을 받은 뒤 커밋·푸시·PR 생성을 진행합니다.

<br>

## 📁 프로젝트 폴더링 Convention

```text
cardy/
├── cardy.xcodeproj
├── cardy/
│   ├── App/             앱 진입점과 Repository 구현체 조립
│   ├── Presentation/    기능별 View, ViewModel, SwiftUI 내비게이션
│   │   ├── AddCard/      카드 추가
│   │   ├── CardDetail/   카드 상세
│   │   ├── Common/       공통 UI와 유틸리티
│   │   ├── MyCards/      내 카드 목록
│   │   ├── Onboarding/   온보딩
│   │   └── Root/         루트 화면과 내비게이션
│   ├── Domain/          카드 모델과 Repository 프로토콜
│   ├── Data/            번들 카탈로그와 등록 정보 저장 구현
│   └── Resources/       앱 에셋, 출시용 카탈로그, 개인정보 매니페스트
├── cardyTests/          유닛 테스트, Stub, 합성 JSON fixture
└── cardyUITests/        화면 전환 및 앱 실행 테스트
```

`Presentation → Domain`과 `Data → Domain`으로 의존성을 둡니다. ViewModel은 Domain의 Repository 프로토콜을 생성자로 받고, `App`이 실제 구현체를 연결합니다. 첫 MVP에서는 이 경로로 직접 조회하며, 복잡한 비즈니스 규칙이 생기면 UseCase를 도입합니다.

카탈로그는 앱 번들의 `Resources/CardCatalog.json`에서 읽습니다. 1차 MVP용 카드와 혜택을 포함합니다. 등록한 카드는 `UserDefaults`에 ID 배열로 저장하며, 등록 순서와 중복 처리를 Repository에서 관리합니다. 합성 데이터는 `cardyTests/Fixtures/`에 둡니다.

새 Swift 파일은 역할에 맞는 폴더에 둡니다. 화면과 화면 상태는 `Presentation/<기능>/View`와 `Presentation/<기능>/ViewModel`에, 화면 전용 구성 요소는 해당 기능의 `Components`에 둡니다. 여러 화면이 함께 쓰는 UI는 `Presentation/Common`에 둡니다.

<br>

## ⚙️ 개발 환경

- Xcode 27 이상과 iOS Simulator 런타임
- 최소 지원 버전 iOS 17.0
- 패키지 관리에는 Swift Package Manager를 사용합니다.

실행·테스트 절차와 에이전트 작업·리뷰 기준은 [AGENTS.md](AGENTS.md)를 참고합니다.
