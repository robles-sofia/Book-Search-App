import SwiftUI
import Foundation

struct Book: Identifiable, Codable {
    let id: String
    let title: String
    let authors: [String]
    let publisher: String?
    let coverURL: String?
    
    var authorsText: String {
        authors.joined(separator: ", ")
    }
}

