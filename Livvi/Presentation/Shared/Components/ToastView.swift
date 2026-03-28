//
//  ToastView.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import SwiftUI

enum ToastType {
    case success
    case error
    case warning

    var color: Color {
        switch self {
        case .success: Color.success
        case .error: Color.error
        case .warning: Color.warning
        }
    }

    var icon: String {
        switch self {
        case .success: "checkmark.circle.fill"
        case .error: "xmark.circle.fill"
        case .warning: "exclamationmark.triangle.fill"
        }
    }
}

struct ToastMessage: Equatable {
    let type: ToastType
    let message: String
    let duration: TimeInterval

    init(type: ToastType, message: String, duration: TimeInterval = 3) {
        self.type = type
        self.message = message
        self.duration = duration
    }

    static func == (lhs: ToastMessage, rhs: ToastMessage) -> Bool {
        lhs.type == rhs.type && lhs.message == rhs.message
    }
}

struct ToastView: View, Equatable {
    let toast: ToastMessage

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: toast.type.icon)
                .foregroundStyle(.white)

            Text(toast.message)
                .foregroundStyle(.white)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(toast.type.color)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.15), radius: 8, y: 4)
    }
}

struct ToastModifier: ViewModifier {
    @Binding var toast: ToastMessage?

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if let toast {
                    ToastView(toast: toast)
                        .padding(.top, 8)
                        .padding(.horizontal)
                        .transition(.move(edge: .top).combined(with: .opacity))
                        .onAppear {
                            Task {
                                try? await Task.sleep(for: .seconds(toast.duration))
                                withAnimation { self.toast = nil }
                            }
                        }
                }
            }
            .animation(.easeInOut(duration: 0.3), value: toast)
    }
}

extension View {
    func toast(_ toast: Binding<ToastMessage?>) -> some View {
        modifier(ToastModifier(toast: toast))
    }
}

// MARK: - Previews

#Preview("Success") {
    Color.clear
        .toast(.constant(ToastMessage(type: .success, message: "Account created successfully!")))
}

#Preview("Error") {
    Color.clear
        .toast(.constant(ToastMessage(type: .error, message: "This email is already registered.")))
}

#Preview("Warning") {
    Color.clear
        .toast(.constant(ToastMessage(type: .warning, message: "Please check your connection.")))
}
