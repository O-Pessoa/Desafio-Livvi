//
//  HTTPClient.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import Foundation

protocol HTTPClientProtocol: Sendable {
    func request<Request: Encodable, Response: Decodable>(
        url: URL,
        method: HTTPMethod,
        body: Request?
    ) async throws -> Response
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

struct HTTPClient: HTTPClientProtocol {
    private let session: URLSession
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder
    private let tokenProvider: @MainActor @Sendable () -> String?

    init(
        session: URLSession = .shared,
        decoder: JSONDecoder = JSONDecoder(),
        encoder: JSONEncoder = JSONEncoder(),
        tokenProvider: @escaping @MainActor @Sendable () -> String? = { nil }
    ) {
        self.session = session
        self.decoder = decoder
        self.encoder = encoder
        self.tokenProvider = tokenProvider
    }

    func request<Request: Encodable, Response: Decodable>(
        url: URL,
        method: HTTPMethod,
        body: Request?
    ) async throws -> Response {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method.rawValue
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")

        if let token = await MainActor.run(body: tokenProvider) {
            urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        if let body {
            urlRequest.httpBody = try encoder.encode(body)
        }

        let (data, response) = try await session.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.unknown(statusCode: 0)
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorDTO = try? decoder.decode(APIErrorDTO.self, from: data) {
                throw APIErrorMapper.toDomain(errorDTO)
            }
            throw APIError.unknown(statusCode: httpResponse.statusCode)
        }

        return try decoder.decode(Response.self, from: data)
    }
}
