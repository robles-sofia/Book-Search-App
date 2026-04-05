import Foundation
import SwiftUI
import Combine

@MainActor
final class FavoritesViewModel: ObservableObject {
    @Published var favorites: [Book] = []
    @Published var errorMessage: String?

    private let store = CoreDataManager.shared

    init() {
        loadFavorites()
    }

    func loadFavorites() {
        do {
            favorites = try store.fetchFavorites()
        } catch {
            errorMessage = "Failed to load favorites."
        }
    }

    func removeFavorite(_ book: Book) {
        do {
            try store.removeFavorite(book)
            loadFavorites()
        } catch {
            errorMessage = "Failed to remove favorite."
        }
    }
}
