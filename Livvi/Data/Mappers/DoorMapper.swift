//
//  DoorMapper.swift
//  Livvi
//

enum DoorMapper {
    static func toDomain(_ dto: DoorDTO) -> Door {
        Door(
            id: dto.id,
            serial: dto.serial,
            lockMac: dto.lockMac,
            name: dto.name,
            address: dto.address,
            latitude: dto.latitude,
            longitude: dto.longitude,
            battery: dto.battery
        )
    }

    static func toDomain(_ dto: DoorsResponseDTO) -> PaginatedResult<Door> {
        PaginatedResult(
            content: dto.content.map { toDomain($0) },
            page: dto.page,
            size: dto.size,
            totalElements: dto.totalElements,
            totalPages: dto.totalPages,
            last: dto.last
        )
    }

    static func toDomain(_ dto: FindDoorsResponseDTO) -> PaginatedResult<Door> {
        PaginatedResult(
            content: dto.content.map { toDomain($0) },
            page: dto.page,
            size: dto.size,
            totalElements: dto.totalElements,
            totalPages: dto.totalPages,
            last: dto.last
        )
    }
}
