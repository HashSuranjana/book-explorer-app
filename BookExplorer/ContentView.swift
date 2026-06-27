//
//  ContentView.swift
//  BookExplorer
//
//  Created by HashX on 2026-06-26.
//


import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = BookViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading books...")
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    List(viewModel.books) { book in
                        BookRowView(book: book)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Book Explorer")
            .searchable(text: $viewModel.searchText, prompt: "Search by title")
            .onSubmit(of: .search) {
                Task {
                    await viewModel.search()
                }
            }
            .task {
                await viewModel.loadBooks()
            }
        } .background(Color(.black))
    }
}

#Preview {
    ContentView()
}
