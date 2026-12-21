//
//  ViewController.swift
//  TestIOsMovies
//
//  Created by Turno Mananas on 21/12/2026.
//

import UIKit

class ListViewController: UIViewController, UISearchResultsUpdating, UITableViewDataSource {



    private var moviesList: [Movie] = []
    private var searchTask: Task<Void, Never>?
    
    private let searchController = UISearchController(
        searchResultsController: nil
    )
    
    @IBOutlet weak var tableView: UITableView!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Movie List"
        // Do any additional setup after loading the view.
        setupSearchController()
        
        tableView.dataSource = self
        
    }

    private func setupSearchController() {
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.hidesNavigationBarDuringPresentation = false
        searchController.searchBar.placeholder = "Buscar películas"

        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false

        definesPresentationContext = true
        


    }
    
    func updateSearchResults(for searchController: UISearchController) {
        guard let query = searchController.searchBar.text,
                      !query.trimmingCharacters(in: .whitespaces).isEmpty else {
                    searchTask?.cancel()
                    moviesList = []
                    tableView.reloadData()
                    return
                }
        
        searchTask?.cancel()

        searchTask = Task {
            try? await Task.sleep(nanoseconds: 400_000_000)
            
            guard !Task.isCancelled else { return }
            
            let results = await MoviesApi.getMoviesByTitle(search: query)
            
            guard !Task.isCancelled else { return }
            
            await MainActor.run {
                self.moviesList = results
                self.tableView.reloadData()
            }
            
            
        }
        
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        moviesList.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "Movie Cell",
            for: indexPath
        ) as! MovieViewCell
        let movie = moviesList[indexPath.row]
        cell.configure(with: movie)
        return cell
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let detailVC = segue.destination as! DetailViewController
        let indexPath = tableView.indexPathForSelectedRow!
        detailVC.movie = moviesList[indexPath.row]
        tableView.deselectRow(at: indexPath, animated: false)
    }
    
    
}

