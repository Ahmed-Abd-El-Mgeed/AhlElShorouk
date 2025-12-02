//
//  dataloader.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 10/10/2021.
//


//

import Foundation
import UIKit

public class DataLoader {
    

    @Published var zkrLoad = [AzKaar]()
   // @Published var GnralZkr = [genralinformationislamic]()
 //   @Published var gnralsonanaboya = [SonanNaboyaA]()
    
    init() {
        
    
        loadAzkarislamyat()
      //  LoadAzkar3ama()
      //  loadSonanNaboya()
        
    }
    


    
    func loadAzkarislamyat() {

            if let fileLocation = Bundle.main.url(forResource: "AzkarIslamyat", withExtension: "json") {

                // do catch in case of an error
                do {
                    let data = try Data(contentsOf: fileLocation)
                    let jsonDecoder = JSONDecoder()
                    let dataFromJson = try jsonDecoder.decode([AzKaar].self, from: data)
                    print("ReadFileIsdone")
                    // Call valuw elly 7atito feeh
                    self.zkrLoad = dataFromJson
                } catch {
                    print(error)
                    print("HelpZZZ")
                }
            }
        }
    
    
    
    
//    func LoadAzkar3ama() {
//
//            if let fileLocation = Bundle.main.url(forResource:"malomatAma", withExtension:"json") {
//
//                // do catch in case of an error
//                do {
//                    let data = try Data(contentsOf: fileLocation)
//                    let jsonDecoder = JSONDecoder()
//                    let dataFromJson = try jsonDecoder.decode([genralinformationislamic].self, from: data)
//                    self.GnralZkr = dataFromJson
//                } catch {
//                    print(error)
//                    print("Help")
//                }
//            }
//        }
//
    
    
    
    
//    func loadSonanNaboya() {
//
//            if let fileLocation = Bundle.main.url(forResource: "SonanNaBoya", withExtension: "json") {
//
//                // do catch in case of an error
//                do {
//                    let data = try Data(contentsOf: fileLocation)
//                    let jsonDecoder = JSONDecoder()
//                    let dataFromJson = try jsonDecoder.decode([SonanNaboyaA].self, from: data)
//              print("DoneSonaNabiya")
//                    // Call valuw elly 7atito feeh
//                    self.gnralsonanaboya = dataFromJson
//                } catch {
//                    print(error)
//                    print("Help")
//                }
//            }
//        }
//
    
    
    

    
    
    
    
}
