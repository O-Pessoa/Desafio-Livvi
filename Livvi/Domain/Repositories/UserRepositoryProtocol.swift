//
//  UserRepositoryProtocol.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

protocol UserRepositoryProtocol: Sendable {
    func signUp(
        firstName: String,
        lastName: String,
        email: String,
        password: String
    ) async throws -> User

    func signIn(
        email: String,
        password: String
    ) async throws -> String
}
