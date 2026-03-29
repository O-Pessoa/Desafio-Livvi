//
//  APIErrorMapperTests.swift
//  LivviTests
//

import Testing
@testable import Livvi

struct APIErrorMapperTests {

    @Test
    func test_quandoCodigoEmailAlreadyExists_entaoRetornaEmailAlreadyExists() {
        let dto = APIErrorDTO(
            code: "EMAIL_ALREADY_EXISTS",
            description: "Email already registered",
            fieldErrors: []
        )

        let error = APIErrorMapper.toDomain(dto)

        guard case .emailAlreadyExists(let description) = error else {
            Issue.record("Expected .emailAlreadyExists, got \(error)")
            return
        }
        #expect(description == "Email already registered")
    }

    @Test
    func test_quandoCodigoInvalidCredentials_entaoRetornaInvalidCredentials() {
        let dto = APIErrorDTO(
            code: "INVALID_CREDENTIALS",
            description: "Wrong password",
            fieldErrors: []
        )

        let error = APIErrorMapper.toDomain(dto)

        guard case .invalidCredentials(let description) = error else {
            Issue.record("Expected .invalidCredentials, got \(error)")
            return
        }
        #expect(description == "Wrong password")
    }

    @Test
    func test_quandoCodigoUnauthorized_entaoRetornaUnauthorized() {
        let dto = APIErrorDTO(
            code: "UNAUTHORIZED",
            description: "Token expired",
            fieldErrors: []
        )

        let error = APIErrorMapper.toDomain(dto)

        guard case .unauthorized(let description) = error else {
            Issue.record("Expected .unauthorized, got \(error)")
            return
        }
        #expect(description == "Token expired")
    }

    @Test
    func test_quandoCodigoValidationError_entaoRetornaValidationErrorComFieldErrors() {
        let dto = APIErrorDTO(
            code: "VALIDATION_ERROR",
            description: "Validation failed",
            fieldErrors: [
                FieldErrorDTO(field: "email", message: "Invalid format"),
                FieldErrorDTO(field: "password", message: "Too short")
            ]
        )

        let error = APIErrorMapper.toDomain(dto)

        guard case .validationError(let description, let fieldErrors) = error else {
            Issue.record("Expected .validationError, got \(error)")
            return
        }
        #expect(description == "Validation failed")
        #expect(fieldErrors.count == 2)
        #expect(fieldErrors[0].field == "email")
        #expect(fieldErrors[0].message == "Invalid format")
        #expect(fieldErrors[1].field == "password")
        #expect(fieldErrors[1].message == "Too short")
    }

    @Test
    func test_quandoCodigoDesconhecido_entaoRetornaUnknown() {
        let dto = APIErrorDTO(
            code: "SOMETHING_ELSE",
            description: "No idea",
            fieldErrors: []
        )

        let error = APIErrorMapper.toDomain(dto)

        guard case .unknown(let statusCode) = error else {
            Issue.record("Expected .unknown, got \(error)")
            return
        }
        #expect(statusCode == 0)
    }
}
