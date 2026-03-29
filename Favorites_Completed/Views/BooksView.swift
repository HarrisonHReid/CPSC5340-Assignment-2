//
//  BooksView.swift
//  Favorites_Completed
//
//  Created by Britt.Reid on 2026-03-29.
//

import SwiftUI

struct BooksView: View {
    @EnvironmentObject var favorites: FavoritesViewModel
    @Binding var searchText: String
    
    var body: some View {
        List {
            ForEach(favorites.filteredBooks(searchText: searchText)) { book in
                BookRowView(book: book)
            }
        }
        .listStyle(.plain)
    }
}
