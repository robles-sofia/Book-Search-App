import Foundation

struct Book: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let authors: [String]
    let publisher: String?
    let coverImageURL: URL?
    let description: String?
}

//api response

struct OpenLibrarySearchResponse: Codable {
    let docs: [OpenLibraryDoc]
}

struct OpenLibraryDoc: Codable {
    let key: String
    let title: String?
    let author_name: [String]?
    let publisher: [String]?
    let cover_i: Int?
    let first_sentence: [String: String]?

    func toBook() -> Book {
        let coverURL = cover_i.flatMap {
            URL(string: "https://covers.openlibrary.org/b/id/\($0)-M.jpg")
        }

        return Book(
            id: key,
            title: title ?? "Unknown Title",
            authors: author_name ?? [],
            publisher: publisher?.first,
            coverImageURL: coverURL,
            description: first_sentence?.values.first
        )
    }
}
