//
//  MovieApi.swift
//  TestIOsMovies
//
//  Created by Turno Mananas on 21/12/2026.
//

import Foundation

class MoviesApi {
    
    static let BASE_URL = "https://www.omdbapi.com/?apikey=f75108b"
    
    static func getMoviesByTitle(search title: String) async -> [Movie] {
        
        guard let url = URL(string: "\(MoviesApi.BASE_URL)&s=\(title)") else {
            print("Invalid url")
            return []
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)

            if let str = String(data: data, encoding: .utf8) {
                print()
            }

            return try JSONDecoder()
                .decode(MovieSearchResponse.self, from: data).Search
        }
        catch {
            print("error: \(error)")
            return []
        }
    }
    
    static func getMoviesById(id imdbID: String) async -> Movie? {
        
        guard let url = URL(string: "\(MoviesApi.BASE_URL)&i=\(imdbID)") else {
            print("Invalid url")
            return nil
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw URLError(.badServerResponse)
            }
            
            guard let str = String(data: data, encoding: .utf8) else {
                
                print()
                throw URLError(.cannotParseResponse)
            }

            return try JSONDecoder()
                .decode(Movie.self, from: data)
        }
        catch {
            print("error: \(error)")
            return nil
        }
    }
}
