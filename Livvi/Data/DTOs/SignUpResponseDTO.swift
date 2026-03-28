//
//  SignUpResponseDTO.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

struct SignUpResponseDTO: Decodable {
    let id: String
    let firstName: String
    let lastName: String
    let email: String
}
