//
//  MainStackView.swift
//  Livvi
//

import SwiftUI

struct MainStackView: View {
    @Binding var router: AppRouter

    var body: some View {
        NavigationStack(path: $router.path) {
            DoorsListView()
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .DoorsList:
                        DoorsListView()
                    default:
                        EmptyView()
                    }
                }
        }
    }
}
