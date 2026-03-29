//
//  UserMapperTests.swift
//  LivviTests
//

import Testing
@testable import Livvi

struct UserMapperTests {

    @Test
    func test_quandoDTOValido_entaoRetornaUserComCamposCorretos() {
        let dto = SignUpResponseDTO(
            id: "abc-123",
            firstName: "Maria",
            lastName: "Silva",
            email: "maria@example.com"
        )

        let user = UserMapper.toDomain(dto)

        #expect(user.id == "abc-123")
        #expect(user.firstName == "Maria")
        #expect(user.lastName == "Silva")
        #expect(user.email == "maria@example.com")
    }

    @Test
    func test_quandoDTOComCamposVazios_entaoRetornaUserComCamposVazios() {
        let dto = SignUpResponseDTO(
            id: "",
            firstName: "",
            lastName: "",
            email: ""
        )

        let user = UserMapper.toDomain(dto)

        #expect(user.id == "")
        #expect(user.firstName == "")
        #expect(user.lastName == "")
        #expect(user.email == "")
    }
}
