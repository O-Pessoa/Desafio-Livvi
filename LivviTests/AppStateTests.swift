//
//  AppStateTests.swift
//  LivviTests
//

import Testing
@testable import Livvi

@MainActor
struct AppStateTests {

    // MARK: - Estado inicial

    @Test
    func test_quandoInicializado_entaoSessionEhNil() {
        let sut = AppState()

        #expect(sut.session == nil)
    }

    @Test
    func test_quandoInicializado_entaoNaoEstaAutenticado() {
        let sut = AppState()

        #expect(sut.isAuthenticated == false)
    }

    // MARK: - setSession

    @Test
    func test_quandoSetSession_entaoArmazenaSession() {
        let sut = AppState()
        let session = UserSession(email: "pedro@example.com", accessToken: "token-123")

        sut.setSession(session)

        #expect(sut.session?.email == "pedro@example.com")
        #expect(sut.session?.accessToken == "token-123")
    }

    @Test
    func test_quandoSetSession_entaoEstaAutenticado() {
        let sut = AppState()
        let session = UserSession(email: "pedro@example.com", accessToken: "token-123")

        sut.setSession(session)

        #expect(sut.isAuthenticated == true)
    }

    // MARK: - clearSession

    @Test
    func test_quandoClearSession_entaoSessionEhNil() {
        let sut = AppState()
        sut.setSession(UserSession(email: "pedro@example.com", accessToken: "token-123"))

        sut.clearSession()

        #expect(sut.session == nil)
    }

    @Test
    func test_quandoClearSession_entaoNaoEstaAutenticado() {
        let sut = AppState()
        sut.setSession(UserSession(email: "pedro@example.com", accessToken: "token-123"))

        sut.clearSession()

        #expect(sut.isAuthenticated == false)
    }

    // MARK: - Substituição de session

    @Test
    func test_quandoSetSessionNovamente_entaoSubstituiSessionAnterior() {
        let sut = AppState()
        sut.setSession(UserSession(email: "primeiro@example.com", accessToken: "token-1"))

        sut.setSession(UserSession(email: "segundo@example.com", accessToken: "token-2"))

        #expect(sut.session?.email == "segundo@example.com")
        #expect(sut.session?.accessToken == "token-2")
    }
}
