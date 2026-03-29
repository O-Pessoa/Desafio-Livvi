//
//  SignUpViewModelTests.swift
//  LivviTests
//

import Testing
import Foundation
@testable import Livvi

@MainActor
struct SignUpViewModelTests {

    private func makeSUT() -> (sut: SignUpViewModel, useCase: MockSignUpUseCase) {
        let useCase = MockSignUpUseCase()
        let sut = SignUpViewModel(signUpUseCase: useCase)
        return (sut, useCase)
    }

    // MARK: - Estado inicial

    @Test
    func test_quandoInicializado_entaoEstadoInicial() {
        let (sut, _) = makeSUT()

        #expect(sut.firstName == "")
        #expect(sut.lastName == "")
        #expect(sut.email == "")
        #expect(sut.password == "")
        #expect(sut.isLoading == false)
        #expect(sut.toast == nil)
        #expect(sut.fieldErrors.isEmpty)
        #expect(sut.shouldDismiss == false)
    }

    // MARK: - Sucesso

    @Test
    func test_quandoSubmitComSucesso_entaoChamaUseCaseComParametrosCorretos() async {
        let (sut, useCase) = makeSUT()
        sut.firstName = "Pedro"
        sut.lastName = "Ramos"
        sut.email = "pedro@example.com"
        sut.password = "secret"

        let task = Task { await sut.submit() }
        try? await Task.sleep(for: .milliseconds(100))
        task.cancel()

        #expect(useCase.executeCallCount == 1)
        #expect(useCase.executeReceivedFirstName == "Pedro")
        #expect(useCase.executeReceivedLastName == "Ramos")
        #expect(useCase.executeReceivedEmail == "pedro@example.com")
        #expect(useCase.executeReceivedPassword == "secret")
    }

    @Test
    func test_quandoSubmitComSucesso_entaoExibeToastDeSucesso() async {
        let (sut, _) = makeSUT()
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "a@b.com"
        sut.password = "pass"

        let task = Task { await sut.submit() }
        try? await Task.sleep(for: .milliseconds(100))
        task.cancel()

        #expect(sut.toast?.type == .success)
        #expect(sut.isLoading == false)
    }

    @Test
    func test_quandoSubmitComSucesso_entaoLimpaFieldErrorsAntes() async {
        let (sut, _) = makeSUT()
        sut.fieldErrors = ["email": "some old error"]
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "a@b.com"
        sut.password = "pass"

        let task = Task { await sut.submit() }
        try? await Task.sleep(for: .milliseconds(100))
        task.cancel()

        #expect(sut.fieldErrors.isEmpty)
    }

    // MARK: - Erro: emailAlreadyExists

    @Test
    func test_quandoUseCaseLancaEmailAlreadyExists_entaoExibeToastDeErro() async {
        let (sut, useCase) = makeSUT()
        useCase.executeResult = .failure(
            APIError.emailAlreadyExists(description: "Email taken")
        )
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "taken@b.com"
        sut.password = "pass"

        await sut.submit()

        #expect(sut.toast?.type == .error)
        #expect(sut.isLoading == false)
        #expect(sut.shouldDismiss == false)
    }

    // MARK: - Erro: validationError

    @Test
    func test_quandoUseCaseLancaValidationError_entaoPreencheFieldErrors() async {
        let (sut, useCase) = makeSUT()
        useCase.executeResult = .failure(
            APIError.validationError(
                description: "Validation failed",
                fieldErrors: [
                    FieldError(field: "email", message: "Invalid email"),
                    FieldError(field: "password", message: "Too short")
                ]
            )
        )
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "bad"
        sut.password = "x"

        await sut.submit()

        #expect(sut.fieldErrors["email"] == "Invalid email")
        #expect(sut.fieldErrors["password"] == "Too short")
        #expect(sut.toast == nil)
        #expect(sut.isLoading == false)
    }

    // MARK: - Erro: networkError

    @Test
    func test_quandoUseCaseLancaNetworkError_entaoExibeToastDeErro() async {
        let (sut, useCase) = makeSUT()
        useCase.executeResult = .failure(
            APIError.networkError(URLError(.notConnectedToInternet))
        )
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "a@b.com"
        sut.password = "pass"

        await sut.submit()

        #expect(sut.toast?.type == .error)
        #expect(sut.isLoading == false)
    }

    // MARK: - Erro: unknown APIError

    @Test
    func test_quandoUseCaseLancaAPIErrorDesconhecido_entaoExibeToastDeErro() async {
        let (sut, useCase) = makeSUT()
        useCase.executeResult = .failure(
            APIError.unknown(statusCode: 500)
        )
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "a@b.com"
        sut.password = "pass"

        await sut.submit()

        #expect(sut.toast?.type == .error)
        #expect(sut.isLoading == false)
    }

    // MARK: - Erro genérico (non-APIError)

    @Test
    func test_quandoUseCaseLancaErroGenerico_entaoExibeToastDeErro() async {
        let (sut, useCase) = makeSUT()
        useCase.executeResult = .failure(URLError(.timedOut))
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "a@b.com"
        sut.password = "pass"

        await sut.submit()

        #expect(sut.toast?.type == .error)
        #expect(sut.isLoading == false)
    }

    // MARK: - Re-submit limpa estado

    @Test
    func test_quandoSubmitNovamente_entaoLimpaEstadoAnterior() async {
        let (sut, useCase) = makeSUT()

        useCase.executeResult = .failure(
            APIError.validationError(
                description: "fail",
                fieldErrors: [FieldError(field: "email", message: "bad")]
            )
        )
        sut.firstName = "A"
        sut.lastName = "B"
        sut.email = "bad"
        sut.password = "x"
        await sut.submit()

        #expect(sut.fieldErrors["email"] == "bad")

        useCase.executeResult = .success(
            User(id: "1", firstName: "A", lastName: "B", email: "good@b.com")
        )
        sut.email = "good@b.com"
        sut.password = "goodpass"

        let task = Task { await sut.submit() }
        try? await Task.sleep(for: .milliseconds(100))
        task.cancel()

        #expect(sut.fieldErrors.isEmpty)
        #expect(sut.toast?.type == .success)
    }
}
