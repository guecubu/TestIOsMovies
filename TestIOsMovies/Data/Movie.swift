//
//  Movie.swift
//  TestIOsMovies
//
//  Created by Turno Mananas on 21/12/2026.
//

struct Movie: Codable {
    var id: String
    var title: String
    var year: String
    var thumbnail: String
    var type: String?
    var runtime: String?
    var genre: String?
    var director: String?
    var writer: String?
    var actors: String?
    var plot: String?
    var language: String?
    var country: String?

    enum CodingKeys: String, CodingKey {
        case id = "imdbID"
        case title = "Title"
        case year = "Year"
        case thumbnail = "Poster"
        case type = "Type"
        case runtime = "Runtime"
        case genre = "Genre"
        case director = "Director"
        case writer = "Writer"
        case actors = "Actors"
        case plot = "Plot"
        case language = "Language"
        case country = "Country"
    }

}

struct MovieSearchResponse: Codable {
    let Search: [Movie]
    let totalResults: String?
    let Response: String
    let Error: String?
}

