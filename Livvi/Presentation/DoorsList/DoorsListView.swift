//
//  DoorsListView.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 29/03/26.
//

import SwiftUI

struct DoorsListView: View {
    @Environment(AppRouter.self) private var router
    @State private var viewModel: DoorsListViewModel

    init(viewModel: DoorsListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(viewModel.doors, id: \.id) { door in
                    DoorCardView(door: door)
                        .onTapGesture {
                            router.present(sheet: .DoorDetail(door))
                        }
                        .onAppear {
                            Task {
                                await viewModel.loadMoreDoorsIfNeeded(currentDoor: door)
                            }
                        }
                }

                if viewModel.isLoading {
                    ProgressView()
                        .padding()
                }
            }
            .padding(.horizontal)
        }
        .toPage()
        .navigationTitle(String(localized: "doorsList.header"))
        .searchable(
            text: $viewModel.searchText,
            prompt: String(localized: "doorsList.search.prompt")
        )
        .onChange(of: viewModel.searchText) {
            viewModel.onSearchTextChanged()
        }
        .toast($viewModel.toast)
        .task {
            await viewModel.loadInitialDoors()
        }
    }
}

private struct PreviewFetchDoorsUseCase: FetchDoorsUseCaseProtocol {
    func execute(page: Int, size: Int) async throws -> PaginatedResult<Door> {
        PaginatedResult(
            content: [
                Door(id: 1, serial: "ABC123", lockMac: "AA:BB:CC", name: "Main Door", address: "123 Street", latitude: -23.5, longitude: -46.6, battery: 87),
                Door(id: 2, serial: "DEF456", lockMac: "DD:EE:FF", name: "Back Door", address: "456 Avenue", latitude: -23.5, longitude: -46.6, battery: 45),
                Door(id: 3, serial: "GHI789", lockMac: "11:22:33", name: "Garage", address: "789 Boulevard", latitude: -23.5, longitude: -46.6, battery: 12),
            ],
            page: 0,
            size: 20,
            totalElements: 3,
            totalPages: 1,
            last: true
        )
    }
}

private struct PreviewFindDoorsUseCase: FindDoorsUseCaseProtocol {
    func execute(name: String, page: Int, size: Int) async throws -> PaginatedResult<Door> {
        PaginatedResult(
            content: [
                Door(id: 1, serial: "ABC123", lockMac: "AA:BB:CC", name: "Main Door", address: "123 Street", latitude: -23.5, longitude: -46.6, battery: 87),
            ],
            page: 0,
            size: 20,
            totalElements: 1,
            totalPages: 1,
            last: true
        )
    }
}

#Preview {
    @Previewable @State var router = AppRouter()
    NavigationStack {
        DoorsListView(
            viewModel: DoorsListViewModel(
                fetchDoorsUseCase: PreviewFetchDoorsUseCase(),
                findDoorsUseCase: PreviewFindDoorsUseCase()
            )
        )
        .sheet(item: $router.sheet) { route in
            switch route {
            case .DoorDetail(let door):
                NavigationStack {
                    DoorDetailView(door: door)
                }
                .presentationDetents([.large])
            default:
                EmptyView()
            }
        }
    }
    .environment(router)
}
