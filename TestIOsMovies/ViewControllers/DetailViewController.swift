//
//  DetailViewController.swift
//  TestIOsMovies
//
//  Created by Turno Mananas on 21/12/2026.
//

import UIKit

class DetailViewController: UIViewController {

    var movie: Movie!
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var posterImage: UIImageView!
    
    @IBOutlet weak var plotLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var runtimeLabel: UILabel!
    @IBOutlet weak var directorLabel: UILabel!
    @IBOutlet weak var genreLabel: UILabel!
    @IBOutlet weak var countryLabel: UILabel!
    
    @IBOutlet var stackViewCollection: [UIView]!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = movie.title
        
        for card in stackViewCollection {
            card.roundCorners(radius: 12)
            card.backgroundColor = UIColor.systemGroupedBackground
        }
        
        Task {
            movie = await MoviesApi.getMoviesById(id: movie.id)
            DispatchQueue.main.async {
                // Ya puedo tocar la vista aqui
                self.loadData()
            }
        }
        

        // Do any additional setup after loading the view.
    }
    
    func loadData() {
        titleLabel.text = movie.title
        posterImage.loadFrom(url: movie.thumbnail)
        plotLabel.text = movie.plot
        yearLabel.text = movie.year
        runtimeLabel.text = movie.runtime
        directorLabel.text = movie.director
        genreLabel.text = movie.genre
        countryLabel.text = movie.country
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
