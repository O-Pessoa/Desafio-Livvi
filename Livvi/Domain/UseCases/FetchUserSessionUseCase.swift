//
//  FetchUserSessionUseCase.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 30/03/26.
//

protocol FetchUserSessionUseCaseProtocol {
    func execute() -> UserSession?
}

class FetchUserSessionUseCase: FetchUserSessionUseCaseProtocol {
    private let repository: UserSessionRepositoryProtocol
    private let appState: AppStateProtocol
    
    init(repository: UserSessionRepositoryProtocol, appState: AppStateProtocol) {
        self.repository = repository
        self.appState = appState
    }
    
    func execute() -> UserSession? {
        if let userSession = repository.load() {
            appState.setSession(userSession)
            return userSession
        }
        return nil
    }
}
