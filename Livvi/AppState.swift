//
//  AppState.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import Foundation

struct UserSession {
    let email: String
    let accessToken: String
}

@Observable
@MainActor
final class AppState {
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
