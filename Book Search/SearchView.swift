import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("Search books...", text: $viewModel.query)
                        .textFieldStyle(.roundedBorder)
                        .submitLabel(.search)
                        .onSubmit {
                            Task { await viewModel.search() }
                        }

                    Button("Go") {
                        Task { await viewModel.search() }
                    }
                }
                .padding()

                if viewModel.isLoading {
                    ProgressView("Loading...")
                    Spacer()
                } else if let error = viewModel.errorMessage {
                    Text(error).foregroundColor(.red)
                    Spacer()
                } else {
                    List(viewModel.books) { book in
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
                                viewModel.toggleFavorite(book)
                            } label: {
                                Image(systemName: viewModel.isFavorite(book) ? "heart.fill" : "heart")
                                    .foregroundColor(viewModel.isFavorite(book) ? .red : .gray)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Search")
        }
    }
}
