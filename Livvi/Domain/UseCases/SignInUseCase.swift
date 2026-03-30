//
//  SignInUseCase.swift
//  Livvi
//

protocol SignInUseCaseProtocol: Sendable {
    func execute(email: String, password: String) async throws -> String
}

struct SignInUseCase: SignInUseCaseProtocol {
    private let userRepository: UserRepositoryProtocol
    private let userSessionRepository: UserSessionRepositoryProtocol
    private let appState: AppStateProtocol

    init(
        userRepository: UserRepositoryProtocol,
        userSessionRepository: UserSessionRepositoryProtocol,
        appState: AppStateProtocol,
    ) {
        self.userRepository = userRepository
        self.userSessionRepository = userSessionRepository
        self.appState = appState
    }

    func execute(email: String, password: String) async throws -> String {
        let token = try await userRepository.signIn(email: email, password: password)
        let userSession = UserSession(
            email: email,
            accessToken: token
        )
        appState.setSession(userSession)
        userSessionRepository.save(session: userSession)
        return token
    }
}
