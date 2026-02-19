//
//  ViewController.swift
//  NoahKellinghausAssign2
//
//  Created by Kellinghaus, Noah M. on 2/18/26.
//

import UIKit

class FirstViewController: UIViewController {

    @IBOutlet weak var stepsLabel: UITextView!
    @IBOutlet weak var calLabel: UITextView!
    @IBOutlet weak var plannerButton: UIButton!
    @IBOutlet weak var scheduleButton: UIButton!
    @IBOutlet weak var backgroundImage: UIImageView!
    
    @IBAction func workoutButton(_ sender: UIButton) {
        let alert = UIAlertController(title: "Alert", message: "This feature has not been devoloped yet!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        self.present(alert, animated: true, completion: nil)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        backgroundImage.alpha = 0.5
        
        stepsLabel.layer.cornerRadius = 10
        stepsLabel.clipsToBounds = true
        calLabel.layer.cornerRadius = 10
        calLabel.clipsToBounds = true
        plannerButton.layer.cornerRadius = 10
        plannerButton.clipsToBounds = true
        scheduleButton.layer.cornerRadius = 10
        scheduleButton.clipsToBounds = true
        
        plannerButton.layer.borderWidth = 5
        plannerButton.layer.borderColor = UIColor.black.cgColor
        
        scheduleButton.layer.borderWidth = 5
        scheduleButton.layer.borderColor = UIColor.black.cgColor
        
    }

    
    
    

}

