//
//  UserRepositoryTests.swift
//  LivviTests
//

import Testing
import Foundation
@testable import Livvi

@MainActor
struct UserRepositoryTests {

    private func makeSUT() -> (sut: UserRepository, httpClient: MockHTTPClient) {
        let httpClient = MockHTTPClient()
        let sut = UserRepository(httpClient: httpClient)
        return (sut, httpClient)
    }

    @Test
    func test_quandoSignUp_entaoEnviaRequestParaURLCorreta() async throws {
        let (sut, httpClient) = makeSUT()
        httpClient.requestResult = SignUpResponseDTO(
            id: "1", firstName: "A", lastName: "B", email: "a@b.com"
        )

        _ = try await sut.signUp(
            firstName: "A", lastName: "B", email: "a@b.com", password: "pass"
        )

        let expectedURL = URL(string: "https://hiring-api.samba.dev.assaabloyglobalsolutions.net/users/signup")!
        #expect(httpClient.requestReceivedURL == expectedURL)
    }

    @Test
    func test_quandoSignUp_entaoUsaMetodoPost() async throws {
        let (sut, httpClient) = makeSUT()
        httpClient.requestResult = SignUpResponseDTO(
            id: "1", firstName: "A", lastName: "B", email: "a@b.com"
        )

        _ = try await sut.signUp(
            firstName: "A", lastName: "B", email: "a@b.com", password: "pass"
        )

        #expect(httpClient.requestReceivedMethod == .post)
    }

    @Test
    func test_quandoSignUp_entaoEnviaBodyComDadosCorretos() async throws {
        let (sut, httpClient) = makeSUT()
        httpClient.requestResult = SignUpResponseDTO(
            id: "1", firstName: "Pedro", lastName: "Ramos", email: "pedro@example.com"
        )

        _ = try await sut.signUp(
            firstName: "Pedro",
            lastName: "Ramos",
            email: "pedro@example.com",
            password: "mypassword"
        )

        let bodyData = try #require(httpClient.requestReceivedBodyData)
        let dict = try #require(
            JSONSerialization.jsonObject(with: bodyData) as? [String: String]
        )
        #expect(dict["firstName"] == "Pedro")
        #expect(dict["lastName"] == "Ramos")
        #expect(dict["email"] == "pedro@example.com")
        #expect(dict["password"] == "mypassword")
    }

    @Test
    func test_quandoSignUpComSucesso_entaoRetornaUserMapeado() async throws {
        let (sut, httpClient) = makeSUT()
        httpClient.requestResult = SignUpResponseDTO(
            id: "xyz", firstName: "Maria", lastName: "Silva", email: "maria@test.com"
        )

        let user = try await sut.signUp(
            firstName: "Maria", lastName: "Silva", email: "maria@test.com", password: "pw"
        )

        #expect(user.id == "xyz")
        #expect(user.firstName == "Maria")
        #expect(user.lastName == "Silva")
        #expect(user.email == "maria@test.com")
    }

    @Test
    func test_quandoHTTPClientLancaErro_entaoPropagaErro() async {
        let (sut, httpClient) = makeSUT()
        httpClient.requestError = APIError.emailAlreadyExists(description: "Exists")

        do {
            _ = try await sut.signUp(
                firstName: "A", lastName: "B", email: "a@b.com", password: "p"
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
