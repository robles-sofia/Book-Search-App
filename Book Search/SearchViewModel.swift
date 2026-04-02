import SwiftUI
import Foundation

@MainActor
class SearchViewModel: ObservableObject {
    @Published var query = ""
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let api = BookAPIService()
    
    func search() async{
        guard !query.isEmpty else { return }
        
        isLoading = true
        errorMessage = nil
        
        do {
            books = try await api.searchBooks(query: query)
        } catch {
            errorMessage = "Failed to fetch books"
        }
        
        isLoading = false
    }
}
