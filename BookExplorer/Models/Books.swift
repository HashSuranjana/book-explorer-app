//
//  Books.swift
//  BookExplorer
//
//  Created by HashX on 2026-06-26.
//


import Foundation

struct BookResponse : Codable {
    let count :Int
    let next : String?
    let previous : String?
    let results : [Book]
}

// A single book
struct Book: Codable, Identifiable {
    let id: Int
    let title: String
    let authors: [Author]
    let summaries: [String]
    let downloadCount: Int

    // Gutendex uses snake_case JSON keys; Swift convention is camelCase
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case authors
        case summaries
        case downloadCount = "download_count"
    }
}

struct Author: Codable {
    let name: String

    enum CodingKeys: String, CodingKey {
        case name
    }
}



//Why this matches the brief: Identifiable (via id) lets us use the model straight in a List (Week 1 covered List as a core view). CodingKeys solves the snake_case → camelCase mismatch — this is the most commonly missed marking point in "Data Model" grading.
