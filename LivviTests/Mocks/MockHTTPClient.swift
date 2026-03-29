//
//  MockHTTPClient.swift
//  LivviTests
//

import Foundation
@testable import Livvi

final class MockHTTPClient: HTTPClientProtocol, @unchecked Sendable {
    var requestCallCount = 0
    var requestReceivedURL: URL?
    var requestReceivedMethod: HTTPMethod?
    var requestReceivedBodyData: Data?

    var requestResult: Any?
    var requestError: Error?

    private let encoder = JSONEncoder()

    func request<Request: Encodable, Response: Decodable>(
        url: URL,
        method: HTTPMethod,
        body: Request?
    ) async throws -> Response {
        requestCallCount += 1
        requestReceivedURL = url
        requestReceivedMethod = method

        if let body {
            requestReceivedBodyData = try? encoder.encode(body)
        }

        if let error = requestError {
            throw error
        }

        guard let result = requestResult as? Response else {
            fatalError("MockHTTPClient: requestResult type mismatch or not set. Expected \(Response.self)")
        }

        return result
    }
}
