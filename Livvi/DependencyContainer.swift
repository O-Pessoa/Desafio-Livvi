//
//  DependencyContainer.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

@MainActor
final class DependencyContainer {
    static let shared = DependencyContainer()
    private init() {}

    let appState = AppState()

    func makeSignUpViewModel() -> SignUpViewModel {
        SignUpViewModel()
    }
}
