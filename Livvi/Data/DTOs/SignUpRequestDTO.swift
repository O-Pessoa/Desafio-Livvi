//
//  SignUpRequestDTO.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

struct SignUpRequestDTO: Encodable {
    let firstName: String
    let lastName: String
    let email: String
    let password: String
}
