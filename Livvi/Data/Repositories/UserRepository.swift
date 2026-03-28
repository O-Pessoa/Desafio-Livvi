//
//  UserRepository.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import Foundation

struct UserRepository: UserRepositoryProtocol {
    private let httpClient: HTTPClientProtocol
    private let basePath = "users"

    init(httpClient: HTTPClientProtocol) {
        self.httpClient = httpClient
    }

    func signUp(
        firstName: String,
        lastName: String,
        email: String,
        password: String
    ) async throws -> User {
        let url = APIConfig.baseURL.appending(path: "\(basePath)/signup")

        let requestDTO = SignUpRequestDTO(
            firstName: firstName,
            lastName: lastName,
            email: email,
            password: password
        )

        let responseDTO: SignUpResponseDTO = try await httpClient.request(
            url: url,
            method: .post,
            body: requestDTO
        )

        return UserMapper.toDomain(responseDTO)
    }

    func signIn(
        email: String,
        password: String
    ) async throws -> String {
        let url = APIConfig.baseURL.appending(path: "\(basePath)/signin")

        let requestDTO = SignInRequestDTO(
            email: email,
            password: password
        )

        let responseDTO: SignInResponseDTO = try await httpClient.request(
            url: url,
            method: .post,
            body: requestDTO
        )

        return responseDTO.token
    }
}
