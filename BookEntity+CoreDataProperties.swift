public import Foundation
public import CoreData


public typealias BookEntityCoreDataPropertiesSet = NSSet

extension BookEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<BookEntity> {
        return NSFetchRequest<BookEntity>(entityName: "BookEntity")
    }

    @NSManaged public var id: String?
    @NSManaged public var title: String?
    @NSManaged public var authors: String?
    @NSManaged public var publisher: String?
    @NSManaged public var coverURL: String?
    @NSManaged public var bookDescription: String?

}

extension BookEntity : Identifiable {

}
