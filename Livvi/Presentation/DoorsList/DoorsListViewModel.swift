//
//  DoorsListViewModel.swift
//  Livvi
//
//  Created by Pedro Pessoa Ramos on 29/03/26.
//

import Foundation

@Observable
@MainActor
final class DoorsListViewModel {
    var doors: [Door] = []
    var isLoading = false
    var toast: ToastMessage?

    private let fetchDoorsUseCase: FetchDoorsUseCaseProtocol
    private var currentPage = 0
    private var totalPages = 1
    private let pageSize = 20

    var hasMorePages: Bool {
        currentPage < totalPages
    }

    init(fetchDoorsUseCase: FetchDoorsUseCaseProtocol) {
        self.fetchDoorsUseCase = fetchDoorsUseCase
    }

    func loadInitialDoors() async {
        guard doors.isEmpty else { return }
        await fetchDoors()
    }

    func loadMoreDoorsIfNeeded(currentDoor: Door) async {
        guard let lastDoor = doors.last,
              lastDoor.id == currentDoor.id,
              hasMorePages,
              !isLoading else { return }
        await fetchDoors()
    }

    private func fetchDoors() async {
        isLoading = true
        toast = nil
        let toastDuration = 2.5
        
        do {
            let result = try await fetchDoorsUseCase.execute(
                page: currentPage,
                size: pageSize
            )
            doors.append(contentsOf: result.content)
            totalPages = result.totalPages
            currentPage += 1
        } catch let error as APIError {
            switch error {
            case .unauthorized:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "doorsList.error.unauthorized"),
                    duration: toastDuration
                )
            case .networkError:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "doorsList.error.network"),
                    duration: toastDuration
                )
            default:
                toast = ToastMessage(
                    type: .error,
                    message: String(localized: "doorsList.error.unknown"),
                    duration: toastDuration
                )
            }
        } catch {
            toast = ToastMessage(
                type: .error,
                message: String(localized: "doorsList.error.network"),
                duration: toastDuration
            )
        }

        isLoading = false
    }
}
