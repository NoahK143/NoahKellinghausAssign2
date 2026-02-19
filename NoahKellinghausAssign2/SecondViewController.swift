//
//  SecondViewController.swift
//  NoahKellinghausAssign2
//
//  Created by Kellinghaus, Noah M. on 2/20/26.
//

import UIKit

class SecondViewController: UIViewController {

    @IBOutlet weak var foodsTitle: UILabel!
    @IBOutlet weak var mealsInput: UITextField!
    @IBOutlet weak var snacksInput: UITextField!
    
    
    @IBOutlet weak var dailyTitle: UILabel!
    @IBOutlet weak var stepsInput: UITextField!
    @IBOutlet weak var activityInput: UITextField!
    
    
    @IBOutlet weak var simOutput: UILabel!
    @IBOutlet weak var summaryOutput: UILabel!
    @IBOutlet weak var stepsOutput: UILabel!
    
    @IBAction func simButton(_ sender: Any) {
        
        let meal = Double(mealsInput.text ?? "") ?? 0
        let snack = Double(snacksInput.text ?? "") ?? 0
        let steps = Double(stepsInput.text ?? "") ?? 0
        let activity = Double(activityInput.text ?? "") ?? 0
        
        let totalIntake = meal + snack
        let totalBurn = 1800.0 + (steps * 0.05) + (activity * 0.05)
        let diffKcal = totalIntake - totalBurn
        
        if totalIntake > totalBurn {
            simOutput.text = "Eating is more than activity."
        } else {
            simOutput.text = "Activity is more than eating."
        }
        
        let lbsChange = abs(diffKcal / 3500.0)
        let stateText = diffKcal >= 0 ? "gain" : "lose"
        
        summaryOutput.text = String(format: "You will %@ %.2f lb today.", stateText, lbsChange)
        
        var extraSteps = 0
        var tempDiff = diffKcal
        if tempDiff > 0 {
            while tempDiff > 0 {
                tempDiff -= 0.05
                extraSteps += 1
            }
        }
        
        let miles = Double(extraSteps) / 2000.0
        stepsOutput.text = "extra steps to balence; \(extraSteps) (~\(String(format: "%.1f", miles)) miles)"
    }
    
    
    @IBAction func exitSegue(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.navigationBar.isHidden = false
        self.title = "Meal Planner"
        foodsTitle.layer.cornerRadius = 5
        foodsTitle.clipsToBounds = true
        foodsTitle.layer.borderWidth = 1
        foodsTitle.layer.borderColor = UIColor.green.cgColor
        
        dailyTitle.layer.cornerRadius = 5
        dailyTitle.clipsToBounds = true
        dailyTitle.layer.borderWidth = 1
        dailyTitle.layer.borderColor = UIColor.green.cgColor
        

    }
    

}
