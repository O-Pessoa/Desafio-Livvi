//
//  DoorMapperTests.swift
//  LivviTests
//

import Testing
@testable import Livvi

struct DoorMapperTests {

    @Test
    func test_quandoDTOValido_entaoRetornaDoorComCamposCorretos() {
        let dto = DoorDTO(
            id: 1,
            serial: "SN-001",
            lockMac: "AA:BB:CC:DD:EE:FF",
            name: "Porta Principal",
            address: "Rua das Flores, 123",
            latitude: -23.5505,
            longitude: -46.6333,
            battery: 85
        )

        let door = DoorMapper.toDomain(dto)

        #expect(door.id == 1)
        #expect(door.serial == "SN-001")
        #expect(door.lockMac == "AA:BB:CC:DD:EE:FF")
        #expect(door.name == "Porta Principal")
        #expect(door.address == "Rua das Flores, 123")
        #expect(door.latitude == -23.5505)
        #expect(door.longitude == -46.6333)
        #expect(door.battery == 85)
    }

    @Test
    func test_quandoDTOComCamposVazios_entaoRetornaDoorComCamposVazios() {
        let dto = DoorDTO(
            id: 0,
            serial: "",
            lockMac: "",
            name: "",
            address: "",
            latitude: 0.0,
            longitude: 0.0,
            battery: 0
        )

        let door = DoorMapper.toDomain(dto)

        #expect(door.id == 0)
        #expect(door.serial == "")
        #expect(door.lockMac == "")
        #expect(door.name == "")
        #expect(door.address == "")
        #expect(door.latitude == 0.0)
        #expect(door.longitude == 0.0)
        #expect(door.battery == 0)
    }

    @Test
    func test_quandoDoorsResponseDTOValido_entaoRetornaPaginatedResultComDoors() {
        let dto = DoorsResponseDTO(
            content: [
                DoorDTO(
                    id: 1,
                    serial: "SN-001",
                    lockMac: "AA:BB:CC:DD:EE:FF",
                    name: "Porta 1",
                    address: "Rua A, 1",
                    latitude: -23.55,
                    longitude: -46.63,
                    battery: 90
                ),
                DoorDTO(
                    id: 2,
                    serial: "SN-002",
                    lockMac: "11:22:33:44:55:66",
                    name: "Porta 2",
                    address: "Rua B, 2",
                    latitude: -22.90,
                    longitude: -43.17,
                    battery: 45
                )
            ],
            page: 0,
            size: 10,
            totalElements: 2,
            totalPages: 1,
            last: true
        )

        let result = DoorMapper.toDomain(dto)

        #expect(result.content.count == 2)
        #expect(result.page == 0)
        #expect(result.size == 10)
        #expect(result.totalElements == 2)
        #expect(result.totalPages == 1)
        #expect(result.last == true)
        #expect(result.content[0].id == 1)
        #expect(result.content[0].name == "Porta 1")
        #expect(result.content[1].id == 2)
        #expect(result.content[1].name == "Porta 2")
    }

    @Test
    func test_quandoDoorsResponseDTOVazio_entaoRetornaPaginatedResultSemDoors() {
        let dto = DoorsResponseDTO(
            content: [],
            page: 0,
            size: 10,
            totalElements: 0,
            totalPages: 0,
            last: true
        )

        let result = DoorMapper.toDomain(dto)

        #expect(result.content.isEmpty)
        #expect(result.page == 0)
        #expect(result.size == 10)
        #expect(result.totalElements == 0)
        #expect(result.totalPages == 0)
        #expect(result.last == true)
    }
}
