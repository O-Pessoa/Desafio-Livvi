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
    var searchText = ""

    private let fetchDoorsUseCase: FetchDoorsUseCaseProtocol
    private let findDoorsUseCase: FindDoorsUseCaseProtocol
    private var currentPage = 0
    private var totalPages = 1
    private let pageSize = 20
    private var searchTask: Task<Void, Never>?

    private var isSearching: Bool {
        !searchText.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var hasMorePages: Bool {
        currentPage < totalPages
    }

    init(
        fetchDoorsUseCase: FetchDoorsUseCaseProtocol,
        findDoorsUseCase: FindDoorsUseCaseProtocol
    ) {
        self.fetchDoorsUseCase = fetchDoorsUseCase
        self.findDoorsUseCase = findDoorsUseCase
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

        if isSearching {
            await searchDoors(query: searchText)
        } else {
            await fetchDoors()
        }
    }

    func onSearchTextChanged() {
        searchTask?.cancel()

        let query = searchText.trimmingCharacters(in: .whitespaces)

        if query.isEmpty {
            resetAndReload()
            return
        }

        searchTask = Task {
            try? await Task.sleep(for: .seconds(1))
            guard !Task.isCancelled else { return }
            resetPagination()
            await searchDoors(query: query)
        }
    }

    private func resetAndReload() {
        resetPagination()
        Task {
            await fetchDoors()
        }
    }

    private func resetPagination() {
        currentPage = 0
        totalPages = 1
        doors = []
    }

    private func fetchDoors() async {
        isLoading = true
        toast = nil

        do {
            let result = try await fetchDoorsUseCase.execute(
                page: currentPage,
                size: pageSize
            )
            doors.append(contentsOf: result.content)
            totalPages = result.totalPages
            currentPage += 1
        } catch {
            handleError(error)
        }

        isLoading = false
    }

    private func searchDoors(query: String) async {
        isLoading = true
        toast = nil

        do {
            let result = try await findDoorsUseCase.execute(
                name: query,
                page: currentPage,
                size: pageSize
            )
            doors.append(contentsOf: result.content)
            totalPages = result.totalPages
            currentPage += 1
        } catch {
            handleError(error)
        }

        isLoading = false
    }

    private func handleError(_ error: Error) {
        let toastDuration = 2.5

        if let apiError = error as? APIError {
            switch apiError {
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
        } else {
            toast = ToastMessage(
                type: .error,
                message: String(localized: "doorsList.error.network"),
                duration: toastDuration
            )
        }
    }
}
