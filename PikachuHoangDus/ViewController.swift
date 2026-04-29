//
//  ViewController.swift
//  PikachuHoangDus
//
//  Created by Nguyễn Đức Hùng - Amobear on 29/4/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var searchButton: UIButton!
    @IBOutlet weak var randomButton: UIButton!
    @IBOutlet weak var itemView: PokemonItemView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        self.fetchPokemon()
    }

    @IBAction func didTapSearchButton(_ sender: Any) {
    }
    
    @IBAction func didTapRandomButton(_ sender: Any) {
    }
    
    private func fetchPokemon() {
        Task {
            do {
                let response = try await APIClient.shared.getPokemon(input: "21")
                
                guard let response else { return }
                
                await MainActor.run {
                    self.itemView.configView(with: response)
                }
                
            } catch {
                print("Error:", error.localizedDescription)
            }
        }
    }
}


