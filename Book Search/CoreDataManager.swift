import CoreData
import Foundation

final class CoreDataManager {
    static let shared = CoreDataManager()

    let container: NSPersistentContainer

    private init() {
        container = NSPersistentContainer(name: "BookModel")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data failed: \(error.localizedDescription)")
            }
        }
    }


    func fetchFavorites() throws -> [Book] {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        let entities = try container.viewContext.fetch(request)
        return entities.compactMap { $0.toBook() }
    }

    func isFavorite(_ book: Book) -> Bool {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", book.id)
        let count = (try? container.viewContext.count(for: request)) ?? 0
        return count > 0
    }

    func addFavorite(_ book: Book) throws {
        guard !isFavorite(book) else { return }

        let entity = BookEntity(context: container.viewContext)
        entity.id = book.id
        entity.title = book.title
        entity.authors = book.authors.joined(separator: ", ")
        entity.publisher = book.publisher
        entity.coverURL = book.coverImageURL?.absoluteString
        entity.bookDescription = book.description

        try container.viewContext.save()
    }

    func removeFavorite(_ book: Book) throws {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", book.id)

        let results = try container.viewContext.fetch(request)
        results.forEach { container.viewContext.delete($0) }

        try container.viewContext.save()
    }
}

//mapping

extension BookEntity {
    func toBook() -> Book? {
        guard let id = id, let title = title else { return nil }

        let authorsArray = (authors ?? "")
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces) }

        let url = coverURL.flatMap { URL(string: $0) }

        return Book(
            id: id,
            title: title,
            authors: authorsArray,
            publisher: publisher,
            coverImageURL: url,
            description: bookDescription
        )
    }
}
