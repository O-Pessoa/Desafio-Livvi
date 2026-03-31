//
//  UserSessionRepository.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 30/03/26.
//

final class UserSessionRepository: UserSessionRepositoryProtocol {
    private let keychain: KeychainProtocol
    
    private let tokenKey = "accessToken"
    private let emailKey = "userEmail"
    
    init(keychain: KeychainProtocol) {
        self.keychain = keychain
    }

    func save(session: UserSession) {
        self.keychain.save(key: tokenKey, value: session.accessToken)
        self.keychain.save(key: emailKey, value: session.email)
    }

    func load() -> UserSession? {
        guard
            let token = Keychain.shared.get(key: tokenKey),
            let email = Keychain.shared.get(key: emailKey)
        else { return nil }

        return UserSession(email: email, accessToken: token)
    }

    func clear() {
        self.keychain.delete(key: tokenKey)
        self.keychain.delete(key: emailKey)
    }
}
