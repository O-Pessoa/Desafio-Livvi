//
//  FindDoorsUseCase.swift
//  Livvi
//

protocol FindDoorsUseCaseProtocol: Sendable {
    func execute(name: String, page: Int, size: Int) async throws -> PaginatedResult<Door>
}

struct FindDoorsUseCase: FindDoorsUseCaseProtocol {
    private let repository: DoorRepositoryProtocol

    init(repository: DoorRepositoryProtocol) {
        self.repository = repository
    }

    func execute(name: String, page: Int, size: Int) async throws -> PaginatedResult<Door> {
        try await repository.findDoors(name: name, page: page, size: size)
    }
}
