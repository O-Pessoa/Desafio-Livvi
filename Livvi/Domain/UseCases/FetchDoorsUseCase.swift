//
//  FetchDoorsUseCase.swift
//  Livvi
//

protocol FetchDoorsUseCaseProtocol: Sendable {
    func execute(page: Int, size: Int) async throws -> PaginatedResult<Door>
}

struct FetchDoorsUseCase: FetchDoorsUseCaseProtocol {
    private let repository: DoorRepositoryProtocol

    init(repository: DoorRepositoryProtocol) {
        self.repository = repository
    }

    func execute(page: Int, size: Int) async throws -> PaginatedResult<Door> {
        try await repository.fetchDoors(page: page, size: size)
    }
}
