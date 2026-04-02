import SwiftUI
import Foundation

class BookAPIService {
    func searchBooks(query: String) async throws -> [Book] {
        let formattedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let urlString = "https://openlibrary.org/search.json?q=\(formattedQuery)"
        
        guard let url = URL(string: urlString) else {
            return []
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoded = try JSONDecoder().decode(OpenLibrarySearchResponse.self, from: data)
        
        return decoded.docs.map { doc in
            Book(
                id: doc.key,
                title: doc.title,
                authors: doc.author_name ?? [],
                publisher: doc.publisher?.first,
                coverURL: doc.cover_i != nil ? "https://covers.openlibrary.org/b/id/\(doc.cover_i!)-M.jpg" : nil
            )
        }
    }
}

//API response models
struct OpenLibraryResponse: Codable {
    let docs: [BookDoc]
}

struct BookDoc: Codable {
    let key: String
    let title: String
    let author_name: [String]?
    let publisher: [String]?
    let cover_i: Int?
}
