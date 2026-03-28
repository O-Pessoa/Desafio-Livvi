//
//  SignInUseCase.swift
//  Livvi
//

protocol SignInUseCaseProtocol: Sendable {
    func execute(email: String, password: String) async throws -> String
}

struct SignInUseCase: SignInUseCaseProtocol {
    private let repository: UserRepositoryProtocol

    init(repository: UserRepositoryProtocol) {
        self.repository = repository
    }

    func execute(email: String, password: String) async throws -> String {
        try await repository.signIn(email: email, password: password)
    }
}
