//
//  SignUpView.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import SwiftUI

struct SignUpView: View {
    @Environment(AppRouter.self) private var router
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
                FieldWithError(errorMessage: viewModel.fieldErrors["firstName"]) {
                    TextField(String(localized: "signup.firstName"), text: $viewModel.firstName)
                        .foregroundStyle(.textSecondary)
                        .textContentType(.givenName)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                        .focused($focusedField, equals: .firstName)
                        .submitLabel(.next)
                        .onSubmit { focusedField = .lastName }
                }

                FieldWithError(errorMessage: viewModel.fieldErrors["lastName"]) {
                    TextField(String(localized: "signup.lastName"), text: $viewModel.lastName)
                        .foregroundStyle(.textSecondary)
                        .textContentType(.familyName)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                        .focused($focusedField, equals: .lastName)
                        .submitLabel(.next)
                        .onSubmit { focusedField = .email }
                }

                FieldWithError(errorMessage: viewModel.fieldErrors["email"]) {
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
                }

                FieldWithError(errorMessage: viewModel.fieldErrors["password"]) {
                    SecureField(String(localized: "signup.password"), text: $viewModel.password)
                        .foregroundStyle(.textSecondary)
                        .textContentType(.newPassword)
                        .textFieldStyle(.roundedBorder)
                        .focused($focusedField, equals: .password)
                        .submitLabel(.done)
                        .onSubmit { focusedField = nil }
                }
            }

            Button(String(localized: "signup.button")) {
                Task { await viewModel.submit() }
            }
            .bold()
            .buttonStyle(.glassProminent)
            .frame(maxWidth: .infinity)
            .disabled(viewModel.isLoading)

            Spacer()
        }
        .padding(.horizontal)
        .toPage()
        .toast($viewModel.toast)
        .onChange(of: viewModel.shouldDismiss) { _, shouldDismiss in
            if shouldDismiss {
                router.pop()
            }
        }
    }
}

private struct PreviewSignUpUseCase: SignUpUseCaseProtocol {
    func execute(firstName: String, lastName: String, email: String, password: String) async throws -> User {
        User(id: "1", firstName: firstName, lastName: lastName, email: email)
    }
}

#Preview {
    NavigationStack {
        SignUpView(
            viewModel: SignUpViewModel(
                signUpUseCase: PreviewSignUpUseCase()
            )
        )
        .environment(AppRouter())
    }
}
