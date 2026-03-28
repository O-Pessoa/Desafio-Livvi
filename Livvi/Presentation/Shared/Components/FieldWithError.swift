//
//  FieldWithError.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import SwiftUI

struct FieldWithError<Content: View>: View {
    let errorMessage: String?
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            content
            if let errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(Color.error)
            }
        }
    }
}
