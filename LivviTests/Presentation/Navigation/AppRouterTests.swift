//
//  AppRouterTests.swift
//  LivviTests
//

import Testing
import SwiftUI
@testable import Livvi

@MainActor
struct AppRouteTests {

    // MARK: - Hashable / Identifiable

    @Test
    func test_quandoMesmoCase_entaoSaoIguais() {
        #expect(AppRoute.SignUp == AppRoute.SignUp)
        #expect(AppRoute.SignIn == AppRoute.SignIn)
        #expect(AppRoute.DoorsList == AppRoute.DoorsList)
    }

    @Test
    func test_quandoCasesDiferentes_entaoNaoSaoIguais() {
        #expect(AppRoute.SignUp != AppRoute.SignIn)
        #expect(AppRoute.SignIn != AppRoute.DoorsList)
        #expect(AppRoute.DoorsList != AppRoute.SignUp)
    }

    @Test
    func test_quandoId_entaoRetornaSelf() {
        #expect(AppRoute.SignUp.id == AppRoute.SignUp)
        #expect(AppRoute.SignIn.id == AppRoute.SignIn)
        #expect(AppRoute.DoorsList.id == AppRoute.DoorsList)
    }
}

@MainActor
struct AppRouterTests {

    // MARK: - Estado inicial

    @Test
    func test_quandoInicializado_entaoPathEstaVazio() {
        let sut = AppRouter()

        #expect(sut.path.isEmpty)
    }

    @Test
    func test_quandoInicializado_entaoSheetEhNil() {
        let sut = AppRouter()

        #expect(sut.sheet == nil)
    }

    @Test
    func test_quandoInicializado_entaoFullScreenCoverEhNil() {
        let sut = AppRouter()

        #expect(sut.fullScreenCover == nil)
    }

    // MARK: - push

    @Test
    func test_quandoPush_entaoAdicionaRotaAoPath() {
        let sut = AppRouter()

        sut.push(.SignUp)

        #expect(sut.path.count == 1)
    }

    @Test
    func test_quandoPushMultiplos_entaoPathTemTodasAsRotas() {
        let sut = AppRouter()

        sut.push(.SignUp)
        sut.push(.SignIn)
        sut.push(.DoorsList)

        #expect(sut.path.count == 3)
    }

    // MARK: - pop

    @Test
    func test_quandoPop_entaoRemoveUltimaRota() {
        let sut = AppRouter()
        sut.push(.SignUp)
        sut.push(.SignIn)

        sut.pop()

        #expect(sut.path.count == 1)
    }

    @Test
    func test_quandoPopComPathVazio_entaoNaoFazNada() {
        let sut = AppRouter()

        sut.pop()

        #expect(sut.path.isEmpty)
    }

    // MARK: - popToRoot

    @Test
    func test_quandoPopToRoot_entaoPathFicaVazio() {
        let sut = AppRouter()
        sut.push(.SignUp)
        sut.push(.SignIn)
        sut.push(.DoorsList)

        sut.popToRoot()

        #expect(sut.path.isEmpty)
    }

    // MARK: - replace

    @Test
    func test_quandoReplaceComPathExistente_entaoMantemMesmoCount() {
        let sut = AppRouter()
        sut.push(.SignUp)

        sut.replace(.DoorsList)

        #expect(sut.path.count == 1)
    }

    @Test
    func test_quandoReplaceComPathVazio_entaoAdicionaRota() {
        let sut = AppRouter()

        sut.replace(.DoorsList)

        #expect(sut.path.count == 1)
    }

    // MARK: - present sheet

    @Test
    func test_quandoPresentSheet_entaoDefineSheet() {
        let sut = AppRouter()

        sut.present(sheet: .SignUp)

        #expect(sut.sheet == .SignUp)
    }

    // MARK: - present fullScreenCover

    @Test
    func test_quandoPresentFullScreenCover_entaoDefineFullScreenCover() {
        let sut = AppRouter()

        sut.present(fullScreenCover: .DoorsList)

        #expect(sut.fullScreenCover == .DoorsList)
    }

    // MARK: - dismiss

    @Test
    func test_quandoDismiss_entaoLimpaSheet() {
        let sut = AppRouter()
        sut.present(sheet: .SignUp)

        sut.dismiss()

        #expect(sut.sheet == nil)
    }

    @Test
    func test_quandoDismiss_entaoLimpaFullScreenCover() {
        let sut = AppRouter()
        sut.present(fullScreenCover: .DoorsList)

        sut.dismiss()

        #expect(sut.fullScreenCover == nil)
    }

    @Test
    func test_quandoDismiss_entaoLimpaAmbosSheetEFullScreenCover() {
        let sut = AppRouter()
        sut.present(sheet: .SignUp)
        sut.present(fullScreenCover: .DoorsList)

        sut.dismiss()

        #expect(sut.sheet == nil)
        #expect(sut.fullScreenCover == nil)
    }
}
