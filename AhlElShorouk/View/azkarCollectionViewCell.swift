//
//  azkarCollectionViewCell.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 10/10/2021.
//

import UIKit
import AudioToolbox


class azkarCollectionViewCell: UICollectionViewCell {
    
    
    @IBOutlet  weak var haeder: UILabel!
    @IBOutlet  weak var Body: UILabel!
    @IBOutlet  weak var fotr: UILabel!
    @IBOutlet  weak var View: UIView!
    @IBOutlet  weak var counter: UILabel!
    @IBOutlet  weak var butonCount: UIButton!
    
    var someValue: Int = 0 {
          didSet {
           
          }
     
    
    }
    
    
    @IBAction func counteradd(_ sender: Any) {
        
        
        if someValue ==  UserDefaults.standard.integer(forKey: "repater") {
            
                AudioServicesPlayAlertSoundWithCompletion(SystemSoundID(kSystemSoundID_Vibrate)) { }
            
        } else {
            
            someValue += 1
            print(someValue)
            butonCount.setTitle("\(someValue)", for: .normal)
        }
        
   
        
    }
    
}
