//
//  APIErrorDTO.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

struct FieldErrorDTO: Decodable {
    let field: String
    let message: String
}

struct APIErrorDTO: Decodable {
    let code: String
    let description: String
    let fieldErrors: [FieldErrorDTO]
}
