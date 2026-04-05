import Foundation
import SwiftUI
import Combine

@MainActor
final class SearchViewModel: ObservableObject {
    @Published var query: String = ""
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let api: BookAPIServiceProtocol = BookAPIService()
    private let store = CoreDataManager.shared

    func search() async {
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        isLoading = true
        errorMessage = nil

        do {
            books = try await api.searchBooks(query: query)
        } catch {
            errorMessage = "Failed to load books."
        }

        isLoading = false
    }

    func toggleFavorite(_ book: Book) {
        do {
            if store.isFavorite(book) {
                try store.removeFavorite(book)
            } else {
                try store.addFavorite(book)
            }
            objectWillChange.send()
        } catch {
            errorMessage = "Failed to update favorites."
        }
    }

    func isFavorite(_ book: Book) -> Bool {
        store.isFavorite(book)
    }
}
