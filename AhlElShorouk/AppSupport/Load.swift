//
//  Load.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 05/10/2021.
//

import Foundation
import UIKit
import JGProgressHUD

let hud = JGProgressHUD(style: .dark)


extension UIViewController {
    func showLoadingView(on view: UIView){
        hud.textLabel.text = NSLocalizedString("loading", comment: "")
        hud.show(in: view)
    }
    
    func hideLoadingView(){
        hud.dismiss(animated: true)
    }
}
