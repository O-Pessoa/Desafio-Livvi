//
//  AppState.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import Foundation

protocol AppStateProtocol: AnyObject {
    var session: UserSession? { get }
    var isAuthenticated: Bool { get }

    func setSession(_ session: UserSession)
    func clearSession()
}

@Observable
@MainActor
final class AppState: AppStateProtocol {
    private(set) var session: UserSession?

    var isAuthenticated: Bool {
        session != nil
    }

    func setSession(_ session: UserSession) {
        self.session = session
    }

    func clearSession() {
        self.session = nil
    }
}
