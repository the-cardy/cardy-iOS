# AGENTS.md

`cardy-iOS`에서 팀원과 코딩 에이전트가 함께 사용하는 작업 및 리뷰 기준입니다. 서비스 이름은 항상 소문자 `cardy`로 씁니다. 개발 환경과 프로젝트 개요는 [README.md](README.md)를 참고합니다.

## 작업 전

1. 사용자 요청과 관련 이슈를 읽고 `git status --short`로 기존 변경을 확인합니다. 작업 트리와 스테이징 영역에 있는 팀원의 변경을 보존합니다.
2. 구현 전에 작업 순서, 변경할 파일, 기술 선택 이유와 확인 방법을 공유합니다. 따라갈 기존 코드가 있다면 해당 파일을 함께 안내합니다.
3. 승인받은 단계의 범위 안에서 작업합니다. 새 라이브러리 도입, 기술 결정 변경, 출시 범위 변경은 진행 전에 확인합니다.
4. 기획·디자인이 확정된 기능만 요청 범위 안에서 구현합니다. 검토만 요청받으면 발견 사항을 파일·줄, 사용자가 겪을 영향, 수정 방향과 함께 설명합니다.
5. 커밋과 푸시에는 각각 사용자 확인이 필요합니다. 커밋 전에 승인된 파일과 이미 스테이징된 다른 작업을 구분합니다.

## 구조와 코드

계층별 책임과 실제 카드 추가 화면의 흐름은 [아키텍처 가이드](Docs/Architecture.md)를 참고합니다.

| 위치 | 책임 | 기존 예시 |
| --- | --- | --- |
| `cardy/cardy/App/` | 앱 시작점과 실제 의존성 조립 | `CardyApp.swift` |
| `cardy/cardy/Presentation/<기능>/` | 화면, 화면 상태, 사용자 입력, 화면 전환 | `AddCard/View/AddCardView.swift`, `AddCard/ViewModel/AddCardViewModel.swift` |
| `cardy/cardy/Domain/` | 앱에서 사용하는 모델과 Repository 계약 | `Models/Card.swift`, `Repositories/CardRepository.swift` |
| `cardy/cardy/Data/` | Domain 계약 구현, 리소스 읽기와 영속 저장 | `Repositories/LocalCardRepository.swift`, `Repositories/UserDefaultsRegisteredCardRepository.swift` |
| `cardy/cardy/Resources/` | 앱에 포함되는 에셋과 데이터 | `CardCatalog.json`, `Assets.xcassets` |
| `cardy/cardyTests/`, `cardy/cardyUITests/` | 유닛·UI 검증과 테스트 전용 데이터 | `CardRepositoryTests.swift`, `Fixtures/` |

- 단일 앱 타깃에서 계층별 구조를 유지하고, Presentation 내부에서 기능을 나눕니다. 새 폴더는 파일이 필요할 때 만듭니다. 새 파일이 예상 타깃에 포함됐는지 확인합니다.
- ViewModel은 `@Observable`을 사용하고, 필요한 Domain Repository를 생성자로 받습니다. Data 구현체와 `Bundle`, `UserDefaults` 조작은 ViewModel에서 직접 사용하지 않습니다. View는 상태를 렌더링하고 사용자 동작을 전달합니다.
- 기존 루트 `NavigationStack`과 SwiftUI 기본 뒤로 가기 동작을 활용합니다. 화면 전환은 View에서 처리하고, 공유 라우터나 UseCase는 이를 필요로 하는 요구가 합의됐을 때 추가합니다.
- 앱 타깃의 기본 actor 격리는 `MainActor`입니다. 저장 작업이나 화면 상태 갱신에 임의의 큐 전환을 추가하기 전에 기존 격리와 취소 동작을 확인합니다. 등록 ID의 읽기·병합·쓰기는 하나의 중단 없는 작업으로 유지합니다.
- 기존 이름과 코드 스타일을 따릅니다. 타입과 파일은 역할이 드러나는 이름을 쓰고, 기능 폴더 안에서 파일을 역할에 따라 View, ViewModel, Model 폴더에 둡니다. 이미 있는 로직을 활용하고, 용도가 명확해질 때 공통화합니다.
- 새 Swift 파일에는 Xcode가 생성하는 상단 헤더를 포함합니다. 각 팀원은 로컬 환경에서 Xcode가 사용하는 본인의 이름을 확인하고, `Created by` 줄에 그 이름과 파일 생성일이 들어가게 합니다. 에이전트나 스크립트로 파일을 만들 때도 같은 형식과 본인의 로컬 작성자 정보를 사용합니다. 기존 파일이나 예시에서 작성자 이름을 복사하거나 공유 템플릿에 특정 이름을 고정하지 않습니다. 파일을 수정하거나 이동할 때는 기존 헤더의 작성자와 생성일을 유지합니다. 기존 헤더가 누락되었으면 파일 이동 이력을 포함한 Git 기록에서 최초 추가 커밋의 작성자와 날짜를 확인한 뒤 추가합니다.

## 데이터와 배포

- 출시 카탈로그는 `Resources/CardCatalog.json`에 둡니다. 실제 카드 데이터는 승인된 자료와 공식 혜택 출처·확인일을 기준으로 반영합니다. 이미 배정된 카드 ID는 표시 이름이나 혜택이 바뀌어도 유지합니다.
- 등록 정보에는 카드 ID만 저장합니다. 기존 등록 순서를 보존하고 새 ID만 한 번 추가합니다. 카탈로그에서 누락된 ID는 표시할 목록을 구성할 때 처리하고 저장값은 유지합니다.
- 합성 fixture와 Stub은 테스트 타깃에 둡니다. 저장소 테스트에는 별도 `UserDefaults` suite를 사용하고 테스트 뒤 정리합니다.
- Apple 계정 로그인 정보, 비밀번호, 인증 코드, 서명 인증서·개인 키, API 토큰을 소스·문서·PR·로그에 넣지 않습니다. Bundle ID, Team, 서명, 권한, 개인정보 매니페스트, 버전, 아이콘은 해당 변경을 요청받았을 때 다룹니다.

## 실행

1. 저장소를 클론한 폴더에서 프로젝트를 엽니다.

   ```bash
   open cardy/cardy.xcodeproj
   ```

2. Xcode 상단에서 공유 스킴 `cardy`와 설치된 iPhone 시뮬레이터를 선택합니다.
3. **Product → Run** (`⌘R`)으로 앱을 실행합니다. 현재는 루트에서 **내 카드 추가** 화면을 열고 뒤로 돌아올 수 있습니다.

시뮬레이터 개발에는 Apple Developer 계정이나 별도 환경 설정 파일이 필요하지 않습니다. 배포용 Bundle ID는 `com.thecardy.app`이며 실기기 서명과 TestFlight 업로드는 배포 담당자가 관리합니다.

## 빌드와 테스트

Xcode에서 **Product → Build** (`⌘B`)와 **Product → Test** (`⌘U`)를 사용할 수 있습니다. 터미널에서는 저장소 루트에서 실행합니다.

```bash
xcodebuild -project cardy/cardy.xcodeproj -scheme cardy \
  -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

테스트에는 실제 시뮬레이터 대상을 지정합니다. `xcrun simctl list devices available`에서 사용할 기기의 UUID를 찾아 아래 `<SIMULATOR_UUID>`를 바꿉니다.

```bash
xcodebuild -project cardy/cardy.xcodeproj -scheme cardy \
  -destination 'platform=iOS Simulator,id=<SIMULATOR_UUID>' test
```

| 타깃 | 역할 |
| --- | --- |
| `cardyTests` | Swift Testing으로 생성자 주입, 카탈로그 디코딩, 카드 ID 등록 및 재조회를 검증합니다. |
| `cardyUITests` | XCTest로 앱 실행과 카드 추가 화면 왕복을 검증합니다. |

## 리뷰와 검증

| 변경 유형 | 검토할 항목 |
| --- | --- |
| View·내비게이션 | 정상 진입과 뒤로 가기, 빈 상태와 실패 상태, 변경 화면의 글자·버튼·안전 영역. UI 변경은 확인한 기기와 결과를 PR에 남깁니다. |
| ViewModel·Domain | Repository 주입 경계, 상태 변경과 취소, 관련 회귀 테스트. 검증이 필요한 행동은 Swift Testing의 `#expect`로 확인합니다. |
| Repository·카탈로그 | 필수·선택 필드 처리, 저장 후 재조회, 중복·순서 유지, 앱 번들과 테스트 fixture 분리. |
| 프로젝트·배포 | 타깃 및 스킴 영향, 시뮬레이터 빌드와 관련 테스트. 실기기·Archive·TestFlight 결과는 실제 수행한 경우에만 기록합니다. |
| 문서 | 경로·명령·타깃 이름이 현재 레포와 일치하는지, 합의 사항과 후속 작업이 구분되는지 확인합니다. |

작업을 마칠 때 변경 파일과 이유, 빌드·테스트 환경과 결과를 공유합니다. 실행하지 못한 검증은 사유를 남기고, UI 변경은 빌드 성공과 화면 확인 결과를 구분합니다. 팀원이 변경 이유와 동작을 리뷰에서 설명할 수 있어야 합니다.
