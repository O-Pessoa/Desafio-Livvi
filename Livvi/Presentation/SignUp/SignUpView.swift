//
//  SignUpView.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import SwiftUI

struct SignUpView: View {
    @State private var viewModel: SignUpViewModel
    @FocusState private var focusedField: Field?

    init(viewModel: SignUpViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Field {
        case firstName, lastName, email, password
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image("LogoAssaAbloy")
                .resizable()
                .scaledToFit()
                .frame(height: 60)

            Text(String(localized: "signup.title"))
                .foregroundStyle(.textPrimary)
                .font(.title)
                .bold()

            VStack(spacing: 12) {
                TextField(String(localized: "signup.firstName"), text: $viewModel.firstName)
                    .foregroundStyle(.textSecondary)
                    .textContentType(.givenName)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .firstName)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .lastName }

                TextField(String(localized: "signup.lastName"), text: $viewModel.lastName)
                    .foregroundStyle(.textSecondary)
                    .textContentType(.familyName)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .lastName)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .email }

                TextField(String(localized: "signup.email"), text: $viewModel.email)
                    .foregroundStyle(.textSecondary)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .email)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .password }

                SecureField(String(localized: "signup.password"), text: $viewModel.password)
                    .foregroundStyle(.textSecondary)
                    .textContentType(.newPassword)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .password)
                    .submitLabel(.done)
                    .onSubmit { focusedField = nil }
            }

            Button(String(localized: "signup.button")) {
                Task { await viewModel.submit() }
            }
            .bold()
            .buttonStyle(.glassProminent)
            .frame(maxWidth: .infinity)

            Spacer()
        }
        .padding(.horizontal)
        .toPage()
    }
}

#Preview {
    NavigationStack {
        SignUpView(viewModel: SignUpViewModel())
    }
}
