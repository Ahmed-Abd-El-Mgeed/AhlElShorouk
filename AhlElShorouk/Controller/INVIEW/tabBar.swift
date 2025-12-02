//
//  tabBar.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 10/10/2021.
//

import UIKit

class tabBar: UITabBarController {

//    override func viewDidLoad() {
//        super.viewDidLoad()
//
//
//    }
    
    
    var freshLaunch = true
    var indexNum = 2
    
    override func viewWillAppear(_ animated: Bool) {
        

         if freshLaunch == true {
             freshLaunch = false
            self.selectedIndex = indexNum
         }
        
    }
    


}
