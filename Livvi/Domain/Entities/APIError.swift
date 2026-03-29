//
//  APIError.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import Foundation

struct FieldError: Sendable {
    let field: String
    let message: String
}

enum APIError: Error {
    case emailAlreadyExists(description: String)
    case invalidCredentials(description: String)
    case unauthorized(description: String)
    case validationError(description: String, fieldErrors: [FieldError])
    case networkError(Error)
    case unknown(statusCode: Int)
}
