import SwiftUI

struct AddCardView: View {
    @State private var viewModel: AddCardViewModel

    init(viewModel: AddCardViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        Group {
            if viewModel.loadFailed {
                Text("카드를 불러오지 못했어요.")
            } else {
                Color.clear
            }
        }
        .navigationTitle("내 카드 추가")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadCards()
        }
    }
}
