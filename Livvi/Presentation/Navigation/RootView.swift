//
//  RootView.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//
import SwiftUI

struct RootView: View {
    @State private var router = AppRouter()

    var body: some View {
        NavigationStack(path: $router.path) {
            SignUpView()
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .SignUp:
                    SignUpView()
                }
            }
        }
        .environment(router)
    }
}
