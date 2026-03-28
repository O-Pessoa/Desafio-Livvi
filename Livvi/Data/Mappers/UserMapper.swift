//
//  UserMapper.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

enum UserMapper {
    static func toDomain(_ dto: SignUpResponseDTO) -> User {
        User(
            id: dto.id,
            firstName: dto.firstName,
            lastName: dto.lastName,
            email: dto.email
        )
    }
}
