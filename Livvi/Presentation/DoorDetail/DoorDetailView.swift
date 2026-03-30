//
//  DoorDetailView.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 29/03/26.
//

import SwiftUI

struct DoorDetailView: View {
    let door: Door

    var body: some View {
        Text(door.name)
            .navigationTitle(door.name)
    }
}
