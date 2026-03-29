//
//  PaginatedResult.swift
//  Livvi
//

struct PaginatedResult<T> {
    let content: [T]
    let page: Int
    let size: Int
    let totalElements: Int
    let totalPages: Int
    let last: Bool
}
