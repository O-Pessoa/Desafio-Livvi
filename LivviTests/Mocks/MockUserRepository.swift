//
//  MockUserRepository.swift
//  LivviTests
//

import Foundation
@testable import Livvi

final class MockUserRepository: UserRepositoryProtocol, @unchecked Sendable {
    var signUpCallCount = 0
    var signUpReceivedFirstName: String?
    var signUpReceivedLastName: String?
    var signUpReceivedEmail: String?
    var signUpReceivedPassword: String?

    var signUpResult: Result<User, Error> = .success(
        User(id: "1", firstName: "John", lastName: "Doe", email: "john@example.com")
    )

    func signUp(
        firstName: String,
        lastName: String,
        email: String,
        password: String
    ) async throws -> User {
        signUpCallCount += 1
        signUpReceivedFirstName = firstName
        signUpReceivedLastName = lastName
        signUpReceivedEmail = email
        signUpReceivedPassword = password
        return try signUpResult.get()
    }

    var signInResult: Result<String, Error> = .success("mock-token")

    func signIn(email: String, password: String) async throws -> String {
        try signInResult.get()
    }
}
