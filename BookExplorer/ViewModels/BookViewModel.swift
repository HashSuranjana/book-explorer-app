//
//  BookViewModel.swift
//  BookExplorer
//
//  Created by HashX on 2026-06-26.
//

import Foundation
import Combine

@MainActor
class BookViewModel: ObservableObject {
    @Published var books: [Book] = []
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private var cancellables = Set<AnyCancellable>()

    init() {
        // When the search bar is cleared, reload the default book list
        $searchText
            .removeDuplicates()
            .filter { $0.isEmpty }
            .sink { [weak self] _ in
                guard let self else { return }
                Task { await self.loadBooks() }
            }
            .store(in: &cancellables)
    }

    func loadBooks() async {
        isLoading = true
        errorMessage = nil
        do {
            books = deduplicated(try await BookService.fetchBooks())
        } catch {
            errorMessage = "Failed to load books. Please try again."
        }
        isLoading = false
    }

    func search() async {
        guard !searchText.isEmpty else { return }
        isLoading = true
        errorMessage = nil
        do {
            books = deduplicated(try await BookService.fetchBooks(searchTerm: searchText))
        } catch {
            errorMessage = "Search failed. Please try again."
        }
        isLoading = false
    }

    // MARK: - Helpers

    /// Removes duplicate books (same id) while preserving order.
    private func deduplicated(_ input: [Book]) -> [Book] {
        var seen = Set<Int>()
        return input.filter { seen.insert($0.id).inserted }
    }
}
