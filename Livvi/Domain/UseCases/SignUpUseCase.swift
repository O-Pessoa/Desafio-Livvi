//
//  SignUpUseCase.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

protocol SignUpUseCaseProtocol: Sendable {
    func execute(
        firstName: String,
        lastName: String,
        email: String,
        password: String
    ) async throws -> User
}

struct SignUpUseCase: SignUpUseCaseProtocol {
    private let repository: UserRepositoryProtocol

    init(repository: UserRepositoryProtocol) {
        self.repository = repository
    }

    func execute(
        firstName: String,
        lastName: String,
        email: String,
        password: String
    ) async throws -> User {
        try await repository.signUp(
            firstName: firstName,
            lastName: lastName,
            email: email,
            password: password
        )
    }
}
