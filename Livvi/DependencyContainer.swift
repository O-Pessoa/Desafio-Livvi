//
//  DependencyContainer.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import Foundation

@MainActor
final class DependencyContainer {
    static let shared = DependencyContainer()
    private init() {}

    let appState = AppState()

    // MARK: - Network

    private lazy var httpClient: HTTPClientProtocol = HTTPClient()

    // MARK: - Repositories

    private lazy var userRepository: UserRepositoryProtocol = UserRepository(
        httpClient: httpClient
    )

    // MARK: - Use Cases

    private lazy var signUpUseCase: SignUpUseCaseProtocol = SignUpUseCase(
        repository: userRepository
    )

    private lazy var signInUseCase: SignInUseCaseProtocol = SignInUseCase(
        repository: userRepository
    )

    // MARK: - ViewModels

    func makeSignUpViewModel() -> SignUpViewModel {
        SignUpViewModel(signUpUseCase: signUpUseCase)
    }

    func makeSignInViewModel() -> SignInViewModel {
        SignInViewModel(signInUseCase: signInUseCase, appState: appState)
    }
}
