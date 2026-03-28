//
//  LivviApp.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import SwiftUI

@main
struct LivviApp: App {
    private let container = DependencyContainer.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(container.appState)
        }
    }
}
