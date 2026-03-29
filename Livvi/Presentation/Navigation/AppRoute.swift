//
//  AppRoute.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//
import SwiftUI

enum AppRoute: Hashable {
    case SignUp
    case SignIn
    case DoorsList
}

@Observable
@MainActor
final class AppRouter {
    var path = NavigationPath()

    func push(_ route: AppRoute) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
    
    func replace(_ route: AppRoute) {
        if !path.isEmpty {
            path.removeLast()
        }
        path.append(route)
    }
}
