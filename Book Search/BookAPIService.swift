import Foundation

protocol BookAPIServiceProtocol {
    func searchBooks(query: String) async throws -> [Book]
}

final class BookAPIService: BookAPIServiceProtocol {
    func searchBooks(query: String) async throws -> [Book] {
        guard let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://openlibrary.org/search.json?q=\(encoded)") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(OpenLibrarySearchResponse.self, from: data)
        return decoded.docs.map { $0.toBook() }
    }
}
