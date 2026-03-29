//
//  SignUpUseCaseTests.swift
//  LivviTests
//

import Testing
@testable import Livvi

@MainActor
struct SignUpUseCaseTests {

    private func makeSUT() -> (sut: SignUpUseCase, repository: MockUserRepository) {
        let repository = MockUserRepository()
        let sut = SignUpUseCase(repository: repository)
        return (sut, repository)
    }

    @Test
    func test_quandoExecutado_entaoChamaRepositoryComParametrosCorretos() async throws {
        let (sut, repository) = makeSUT()

        _ = try await sut.execute(
            firstName: "Pedro",
            lastName: "Ramos",
            email: "pedro@example.com",
            password: "secret123"
        )

        #expect(repository.signUpCallCount == 1)
        #expect(repository.signUpReceivedFirstName == "Pedro")
        #expect(repository.signUpReceivedLastName == "Ramos")
        #expect(repository.signUpReceivedEmail == "pedro@example.com")
        #expect(repository.signUpReceivedPassword == "secret123")
    }

    @Test
    func test_quandoRepositoryRetornaSucesso_entaoRetornaUser() async throws {
        let (sut, repository) = makeSUT()
        let expectedUser = User(id: "42", firstName: "Ana", lastName: "Lima", email: "ana@example.com")
        repository.signUpResult = .success(expectedUser)

        let result = try await sut.execute(
            firstName: "Ana",
            lastName: "Lima",
            email: "ana@example.com",
            password: "pass"
        )

        #expect(result.id == expectedUser.id)
        #expect(result.firstName == expectedUser.firstName)
        #expect(result.lastName == expectedUser.lastName)
        #expect(result.email == expectedUser.email)
    }

    @Test
    func test_quandoRepositoryLancaErro_entaoPropagaErro() async {
        let (sut, repository) = makeSUT()
        repository.signUpResult = .failure(
            APIError.emailAlreadyExists(description: "Email taken")
        )

        do {
            _ = try await sut.execute(
                firstName: "A",
                lastName: "B",
                email: "taken@example.com",
                password: "pass"
            )
            Issue.record("Expected error to be thrown")
        } catch let error as APIError {
            guard case .emailAlreadyExists = error else {
                Issue.record("Expected .emailAlreadyExists, got \(error)")
                return
            }
        } catch {
            Issue.record("Unexpected error type: \(error)")
        }
    }
}
