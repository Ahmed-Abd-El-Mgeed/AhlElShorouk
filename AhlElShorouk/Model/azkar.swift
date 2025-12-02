//
//  azkar.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 10/10/2021.
//

import Foundation


struct AzKaar: Codable {
    
    var Body: String?
    var Footer: String?
    var Header: String?
    var Order: Int?
    var Repeat: Int?
    var Title: String?
    var id: Int?
    
}


struct AzKaarSound: Codable {
    
  
    var Title: String?
    var TitleSound: String?
    
    
    init (Title: String, TitleSound: String ) {
        
        self.Title = Title
        self.TitleSound = TitleSound
       
        
    }
}
