//
//  APIErrorMapper.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

enum APIErrorMapper {
    static func toDomain(_ dto: APIErrorDTO) -> APIError {
        switch dto.code {
        case "EMAIL_ALREADY_EXISTS":
            return .emailAlreadyExists(description: dto.description)
        case "INVALID_CREDENTIALS":
            return .invalidCredentials(description: dto.description)
        case "UNAUTHORIZED":
            return .unauthorized(description: dto.description)
        case "VALIDATION_ERROR":
            let fieldErrors = dto.fieldErrors.map {
                FieldError(field: $0.field, message: $0.message)
            }
            return .validationError(description: dto.description, fieldErrors: fieldErrors)
        default:
            return .unknown(statusCode: 0)
        }
    }
}
