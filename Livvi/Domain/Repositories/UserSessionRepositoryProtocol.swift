//
//  UserSessionRepositoryProtocol.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 30/03/26.
//

protocol UserSessionRepositoryProtocol {
    func save(session: UserSession)
    func load() -> UserSession?
    func clear()
}
