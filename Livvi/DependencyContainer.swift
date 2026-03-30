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

    private lazy var httpClient: HTTPClientProtocol = HTTPClient(
        tokenProvider: { [appState] in appState.session?.accessToken }
    )

    // MARK: - Repositories

    private lazy var userRepository: UserRepositoryProtocol = UserRepository(
        httpClient: httpClient
    )

    private lazy var doorRepository: DoorRepositoryProtocol = DoorRepository(
        httpClient: httpClient
    )

    // MARK: - Use Cases

    private lazy var signUpUseCase: SignUpUseCaseProtocol = SignUpUseCase(
        repository: userRepository
    )

    private lazy var signInUseCase: SignInUseCaseProtocol = SignInUseCase(
        repository: userRepository
    )

    private lazy var fetchDoorsUseCase: FetchDoorsUseCaseProtocol = FetchDoorsUseCase(
        repository: doorRepository
    )

    private lazy var findDoorsUseCase: FindDoorsUseCaseProtocol = FindDoorsUseCase(
        repository: doorRepository
    )

    // MARK: - ViewModels

    func makeSignUpViewModel() -> SignUpViewModel {
        SignUpViewModel(signUpUseCase: signUpUseCase)
    }

    func makeSignInViewModel() -> SignInViewModel {
        SignInViewModel(signInUseCase: signInUseCase, appState: appState)
    }

    func makeDoorsListViewModel() -> DoorsListViewModel {
        DoorsListViewModel(
            fetchDoorsUseCase: fetchDoorsUseCase,
            findDoorsUseCase: findDoorsUseCase
        )
    }
}
