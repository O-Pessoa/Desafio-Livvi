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
        NavigationStack(path: $router.path) {
            SignUpView(viewModel: container.makeSignUpViewModel())
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .SignUp:
                    SignUpView(viewModel: container.makeSignUpViewModel())
                }
            }
        }
        .environment(router)
    }
}
