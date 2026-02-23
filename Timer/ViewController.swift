//
//  ViewController.swift
//  Timer
//
//  Created by Айгерим Акылбекова on 22.02.2026.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var text: UITextField!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "SecondVC" {
            if let vc = segue.destination as? SecondViewController {
                vc.time = Int(text.text!) ?? 0
            }
        }
    }

}

