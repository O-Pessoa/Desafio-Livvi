//
//  DoorRepository.swift
//  Livvi
//

import Foundation

struct DoorRepository: DoorRepositoryProtocol {
    private let httpClient: HTTPClientProtocol
    private let basePath = "doors"

    init(httpClient: HTTPClientProtocol) {
        self.httpClient = httpClient
    }

    func fetchDoors(page: Int, size: Int) async throws -> PaginatedResult<Door> {
        var url = APIConfig.baseURL.appending(path: basePath)
        url.append(queryItems: [
            URLQueryItem(name: "page", value: String(page)),
            URLQueryItem(name: "size", value: String(size))
        ])

        let responseDTO: DoorsResponseDTO = try await httpClient.request(
            url: url,
            method: .get,
            body: nil as String?
        )

        return DoorMapper.toDomain(responseDTO)
    }
}
