//
// FavoritesView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.


import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var favorites: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            List {
                // Section for Cities
                let favCities = favorites.cities.filter { $0.isFavorite }
                if !favCities.isEmpty {
                    Section("Favorite Cities") {
                        ForEach(favCities) { city in
                            CityCardView(city: city)
                        }
                    }
                }
                
                // Section for Hobbies
                let favHobbies = favorites.hobbies.filter { $0.isFavorite }
                if !favHobbies.isEmpty {
                    Section("Favorite Hobbies") {
                        ForEach(favHobbies) { hobby in
                            HobbyRowView(hobby: hobby)
                        }
                    }
                }
                
                // Section for Books
                let favBooks = favorites.books.filter { $0.isFavorite }
                if !favBooks.isEmpty {
                    Section("Favorite Books") {
                        ForEach(favBooks) { book in
                            BookRowView(book: book)
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
            .overlay {
                if favorites.cities.filter({$0.isFavorite}).isEmpty &&
                   favorites.hobbies.filter({$0.isFavorite}).isEmpty &&
                   favorites.books.filter({$0.isFavorite}).isEmpty {
                    VStack {
                        Image(systemName: "heart.slash")
                            .font(.largeTitle)
                            .padding(.bottom, 8)
                        Text("No favorites yet.")
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
    }
}
