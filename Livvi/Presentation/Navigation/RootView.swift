//
//  RootView.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//
import SwiftUI

struct RootView: View {
    @State private var router = AppRouter()
    private let container = DependencyContainer.shared

    var body: some View {
        if container.appState.isAuthenticated {
            MainStackView(router: $router)
                .environment(router)
        } else {
            AuthStackView()
        }
    }
}
