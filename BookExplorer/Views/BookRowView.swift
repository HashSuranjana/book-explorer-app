//
//  BookRowView.swift
//  BookExplorer
//
//  Created by HashX on 2026-06-26.
//

import SwiftUI

struct BookRowView: View {
    let book: Book

    private var authorNames: String {
        book.authors.isEmpty
            ? "Unknown author"
            : book.authors.map { $0.name }.joined(separator: ", ")
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Title with a warm amber accent
            Text(book.title)
                .font(.headline)
                .foregroundColor(Color(red: 0.18, green: 0.16, blue: 0.12))

            // Author in a muted teal
            Text(authorNames)
                .font(.subheadline)
                .foregroundColor(Color(red: 0.25, green: 0.55, blue: 0.50))

            if let summary = book.summaries.first {
                Text(summary)
                    .font(.caption)
                    .foregroundColor(Color(red: 0.40, green: 0.38, blue: 0.36))
                    .lineLimit(3)
            }

            HStack(spacing: 4) {
                Image(systemName: "arrow.down.circle.fill")
                    .foregroundColor(Color(red: 0.85, green: 0.55, blue: 0.20))
                Text("\(book.downloadCount) downloads")
                    .foregroundColor(Color(red: 0.85, green: 0.55, blue: 0.20))
            }
            .font(.caption2)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(red: 0.98, green: 0.96, blue: 0.90))
                .shadow(color: Color.black.opacity(0.07), radius: 4, x: 0, y: 2)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color(red: 0.85, green: 0.78, blue: 0.65).opacity(0.5), lineWidth: 1)
        )
        .padding(.vertical, 4)
    }
}

#Preview {
    List {
        BookRowView(book: Book(
            id: 1,
            title: "Pride and Prejudice",
            authors: [Author(name: "Jane Austen")],
            summaries: ["A classic novel of manners, marriage, and society in Regency-era England."],
            downloadCount: 72_521
        ))
    }
    .listStyle(.plain)
}
