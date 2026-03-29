//
//  MockSignUpUseCase.swift
//  LivviTests
//

import Foundation
@testable import Livvi

final class MockSignUpUseCase: SignUpUseCaseProtocol, @unchecked Sendable {
    var executeCallCount = 0
    var executeReceivedFirstName: String?
    var executeReceivedLastName: String?
    var executeReceivedEmail: String?
    var executeReceivedPassword: String?

    var executeResult: Result<User, Error> = .success(
        User(id: "1", firstName: "John", lastName: "Doe", email: "john@example.com")
    )

    func execute(
        firstName: String,
        lastName: String,
        email: String,
        password: String
    ) async throws -> User {
        executeCallCount += 1
        executeReceivedFirstName = firstName
        executeReceivedLastName = lastName
        executeReceivedEmail = email
        executeReceivedPassword = password
        return try executeResult.get()
    }
}
