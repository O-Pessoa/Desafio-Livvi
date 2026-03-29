//
//  MainStackView.swift
//  Livvi
//

import SwiftUI

struct MainStackView: View {
    @Binding var router: AppRouter
    private let container = DependencyContainer.shared

    var body: some View {
        NavigationStack(path: $router.path) {
            DoorsListView(viewModel: container.makeDoorsListViewModel())
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .DoorsList:
                        DoorsListView(viewModel: container.makeDoorsListViewModel())
                    default:
                        EmptyView()
                    }
                }
        }
    }
}
