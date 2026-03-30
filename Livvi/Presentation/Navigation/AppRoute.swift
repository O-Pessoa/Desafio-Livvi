//
//  AppRoute.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//
import SwiftUI

enum AppRoute: Hashable, Identifiable {
    case SignUp
    case SignIn
    case DoorsList
    case DoorDetail(Door)
    
    var id: Int { hashValue }
}

@Observable
@MainActor
final class AppRouter {
    var path = NavigationPath()
    var sheet: AppRoute?
    var fullScreenCover: AppRoute?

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
    
    func present(sheet route: AppRoute) {
        sheet = route
    }

    func present(fullScreenCover route: AppRoute) {
        fullScreenCover = route
    }
    
    func dismiss() {
        sheet = nil
        fullScreenCover = nil
    }
}
