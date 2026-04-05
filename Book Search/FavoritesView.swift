import SwiftUI

struct FavoritesView: View {
    @StateObject private var viewModel = FavoritesViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.favorites.isEmpty {
                    Text("No favorites yet.")
                        .foregroundColor(.secondary)
                } else {
                    List {
                        ForEach(viewModel.favorites) { book in
                            HStack {
                                AsyncImage(url: book.coverImageURL) { image in
                                    image.resizable()
                                } placeholder: {
                                    Color.gray.opacity(0.2)
                                }
                                .frame(width: 60, height: 90)
                                .cornerRadius(6)

                                VStack(alignment: .leading) {
                                    Text(book.title).font(.headline)
                                    Text(book.authors.joined(separator: ", "))
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                Button {
                                    viewModel.removeFavorite(book)
                                } label: {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(.red)
                                }
                            }
                        }
                        .onDelete { indexSet in
                            indexSet.map { viewModel.favorites[$0] }.forEach {
                                viewModel.removeFavorite($0)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
            .toolbar {
                Button("Refresh") {
                    viewModel.loadFavorites()
                }
            }
        }
    }
}
