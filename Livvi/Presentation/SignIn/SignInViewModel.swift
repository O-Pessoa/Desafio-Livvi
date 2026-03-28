//
//  SignInViewModel.swift
//  Livvi
//

import Foundation

@Observable
@MainActor
final class SignInViewModel {
    var email = ""
    var password = ""
    var isLoading = false
    var toast: ToastMessage?

    private let signInUseCase: SignInUseCaseProtocol
    private let appState: AppState

    init(signInUseCase: SignInUseCaseProtocol, appState: AppState) {
        self.signInUseCase = signInUseCase
        self.appState = appState
    }

    func submit() async {
        isLoading = true
        toast = nil
        let toastDuration = 2.5

        do {
            let token = try await signInUseCase.execute(
                email: email,
                password: password
            )
            appState.setSession(UserSession(email: email, accessToken: token))
            toast = ToastMessage(
                type: .success,
                message: String(localized: "signin.success"),
                duration: toastDuration
            )
        } catch let error as APIError {
            switch error {
            case .invalidCredentials:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "signin.error.invalidCredentials"),
                    duration: toastDuration
                )
            case .networkError:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "signin.error.network"),
                    duration: toastDuration
                )
            default:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "signin.error.unknown"),
                    duration: toastDuration
                )
            }
        } catch {
            toast = ToastMessage(
                type: .error,
                message: String(localized: "signin.error.network"),
                duration: toastDuration
            )
        }

        isLoading = false
    }
}
