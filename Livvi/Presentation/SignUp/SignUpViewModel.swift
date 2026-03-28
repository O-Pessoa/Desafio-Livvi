//
//  SignUpViewModel.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 28/03/26.
//

import Foundation

@Observable
@MainActor
final class SignUpViewModel {
    var firstName = ""
    var lastName = ""
    var email = ""
    var password = ""
    var isLoading = false
    var toast: ToastMessage?
    var fieldErrors: [String: String] = [:]
    var shouldDismiss = false

    private let signUpUseCase: SignUpUseCaseProtocol

    init(signUpUseCase: SignUpUseCaseProtocol) {
        self.signUpUseCase = signUpUseCase
    }

    func submit() async {
        isLoading = true
        toast = nil
        fieldErrors = [:]
        let toastDuration = 2.5

        do {
            _ = try await signUpUseCase.execute(
                firstName: firstName,
                lastName: lastName,
                email: email,
                password: password
            )
            toast = ToastMessage(
                type: .success,
                message: String(localized: "signup.success"),
                duration: toastDuration
            )
            isLoading = false
            try? await Task.sleep(for: .seconds(toastDuration))
            shouldDismiss = true
            return
        } catch let error as APIError {
            switch error {
            case .emailAlreadyExists:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "signup.error.emailAlreadyExists"),
                    duration: toastDuration
                )
            case .validationError(_, let errors):
                for error in errors {
                    fieldErrors[error.field] = error.message
                }
            case .networkError:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "signup.error.network"),
                    duration: toastDuration
                )
            case .unknown:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "signup.error.unknown"),
                    duration: toastDuration
                )
            }
        } catch {
            toast = ToastMessage(
                type: .error,
                message: String(localized: "signup.error.network"),
                duration: toastDuration
            )
        }

        isLoading = false
    }
}
