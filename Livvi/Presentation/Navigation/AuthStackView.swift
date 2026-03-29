//
//  AuthStackView.swift
//  Livvi
//

import SwiftUI

struct AuthStackView: View {
    @State private var router = AppRouter()
    private let container = DependencyContainer.shared

    var body: some View {
        NavigationStack(path: $router.path) {
            SignInView(viewModel: container.makeSignInViewModel())
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .SignUp:
                        SignUpView(viewModel: container.makeSignUpViewModel())
                    default:
                        EmptyView()
                    }
                }
        }
        .environment(router)
    }
}
