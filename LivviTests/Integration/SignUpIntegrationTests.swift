//
//  SignUpIntegrationTests.swift
//  LivviTests
//

import Testing
import Foundation
@testable import Livvi

// MARK: - Data Layer (Repository + Mapper real, MockHTTPClient)

@MainActor
struct SignUpRepositoryIntegrationTests {

    @Test
    func test_quandoHTTPClientRetornaDTOValido_entaoRepositoryRetornaUserMapeado() async throws {
        let httpClient = MockHTTPClient()
        let repository = UserRepository(httpClient: httpClient)

        httpClient.requestResult = SignUpResponseDTO(
            id: "integration-1",
            firstName: "Lucas",
            lastName: "Oliveira",
            email: "lucas@test.com"
        )

        let user = try await repository.signUp(
            firstName: "Lucas",
            lastName: "Oliveira",
            email: "lucas@test.com",
            password: "strongpass"
        )

        #expect(user.id == "integration-1")
        #expect(user.firstName == "Lucas")
        #expect(user.lastName == "Oliveira")
        #expect(user.email == "lucas@test.com")

        let expectedURL = URL(string: "https://hiring-api.samba.dev.assaabloyglobalsolutions.net/users/signup")!
        #expect(httpClient.requestReceivedURL == expectedURL)
        #expect(httpClient.requestReceivedMethod == .post)
    }

    @Test
    func test_quandoHTTPClientLancaAPIError_entaoRepositoryPropagaErro() async {
        let httpClient = MockHTTPClient()
        let repository = UserRepository(httpClient: httpClient)

        httpClient.requestError = APIError.emailAlreadyExists(description: "Already registered")

        do {
            _ = try await repository.signUp(
                firstName: "A", lastName: "B", email: "dup@test.com", password: "pw"
            )
            Issue.record("Expected error to be thrown")
        } catch let error as APIError {
            guard case .emailAlreadyExists(let desc) = error else {
                Issue.record("Expected .emailAlreadyExists, got \(error)")
                return
            }
            #expect(desc == "Already registered")
        } catch {
            Issue.record("Unexpected error type: \(error)")
        }
    }
}

// MARK: - Presentation + Domain (ViewModel + UseCase real, MockUserRepository)

@MainActor
struct SignUpFlowIntegrationTests {

    private func makeSUT() -> (sut: SignUpViewModel, repository: MockUserRepository) {
        let repository = MockUserRepository()
        let useCase = SignUpUseCase(repository: repository)
        let sut = SignUpViewModel(signUpUseCase: useCase)
        return (sut, repository)
    }

    @Test
    func test_quandoSubmitComSucessoAtravesDeTodasCamadas_entaoExibeToastDeSucesso() async {
        let (sut, repository) = makeSUT()
        repository.signUpResult = .success(
            User(id: "flow-1", firstName: "Carla", lastName: "Mendes", email: "carla@test.com")
        )
        sut.firstName = "Carla"
        sut.lastName = "Mendes"
        sut.email = "carla@test.com"
        sut.password = "password123"

        let task = Task { await sut.submit() }
        try? await Task.sleep(for: .milliseconds(100))
        task.cancel()

        #expect(sut.toast?.type == .success)
        #expect(sut.isLoading == false)
        #expect(repository.signUpCallCount == 1)
        #expect(repository.signUpReceivedEmail == "carla@test.com")
    }

    @Test
    func test_quandoRepositoryFalhaComValidationError_entaoViewModelExibeFieldErrors() async {
        let (sut, repository) = makeSUT()
        repository.signUpResult = .failure(
            APIError.validationError(
                description: "Invalid input",
                fieldErrors: [
                    FieldError(field: "firstName", message: "Required"),
                    FieldError(field: "email", message: "Invalid format")
                ]
            )
        )
        sut.firstName = ""
        sut.lastName = "B"
        sut.email = "invalid"
        sut.password = "pass"

        await sut.submit()

        #expect(sut.fieldErrors["firstName"] == "Required")
        #expect(sut.fieldErrors["email"] == "Invalid format")
        #expect(sut.toast == nil)
        #expect(sut.isLoading == false)
    }

    @Test
    func test_quandoRepositoryFalhaComEmailAlreadyExists_entaoViewModelExibeToastDeErro() async {
        let (sut, repository) = makeSUT()
        repository.signUpResult = .failure(
            APIError.emailAlreadyExists(description: "Duplicate")
        )
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "dup@test.com"
        sut.password = "pass"

        await sut.submit()

        #expect(sut.toast?.type == .error)
        #expect(sut.isLoading == false)
        #expect(sut.shouldDismiss == false)
    }
}
