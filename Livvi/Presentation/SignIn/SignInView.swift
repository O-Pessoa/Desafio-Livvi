//
//  SignInView.swift
//  Livvi
//

import SwiftUI

struct SignInView: View {
    @Environment(AppRouter.self) private var router
    @State private var viewModel: SignInViewModel
    @FocusState private var focusedField: Field?

    init(viewModel: SignInViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Field {
        case email, password
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image("LogoAssaAbloy")
                .resizable()
                .scaledToFit()
                .frame(height: 60)

            Text(String(localized: "signin.title"))
                .foregroundStyle(.textPrimary)
                .font(.title)
                .bold()

            VStack(spacing: 12) {
                TextField(String(localized: "signin.email"), text: $viewModel.email)
                    .foregroundStyle(.textSecondary)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .email)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .password }

                SecureField(String(localized: "signin.password"), text: $viewModel.password)
                    .foregroundStyle(.textSecondary)
                    .textContentType(.password)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .password)
                    .submitLabel(.done)
                    .onSubmit { focusedField = nil }
            }

            Button(String(localized: "signin.button")) {
                Task { await viewModel.submit() }
            }
            .bold()
            .buttonStyle(.glassProminent)
            .frame(maxWidth: .infinity)
            .disabled(viewModel.isLoading)

            Button(String(localized: "signin.signUpButton")) {
                router.push(.SignUp)
            }
            .tint(.textPrimary)

            Spacer()
        }
        .padding(.horizontal)
        .toPage()
        .toast($viewModel.toast)
        .onAppear {
            viewModel.onAppear()
        }
    }
}

private struct PreviewSignInUseCase: SignInUseCaseProtocol {
    func execute(email: String, password: String) async throws -> String {
        "preview-token"
    }
}

private struct PreviewFetchUserSessionUseCase: FetchUserSessionUseCaseProtocol {
    func execute() -> UserSession? {
        nil
    }
}

#Preview {
    NavigationStack {
        SignInView(
            viewModel: SignInViewModel(
                signInUseCase: PreviewSignInUseCase(),
                fetchUserSessionUseCase: PreviewFetchUserSessionUseCase()
            )
        )
        .environment(AppRouter())
    }
}
