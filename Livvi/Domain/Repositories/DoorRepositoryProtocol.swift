//
//  DoorRepositoryProtocol.swift
//  Livvi
//

protocol DoorRepositoryProtocol: Sendable {
    func fetchDoors(page: Int, size: Int) async throws -> PaginatedResult<Door>
    func findDoors(name: String, page: Int, size: Int) async throws -> PaginatedResult<Door>
}
