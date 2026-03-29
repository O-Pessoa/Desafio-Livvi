//
//  DoorRepositoryProtocol.swift
//  Livvi
//

protocol DoorRepositoryProtocol: Sendable {
    func fetchDoors(page: Int, size: Int) async throws -> PaginatedResult<Door>
}
