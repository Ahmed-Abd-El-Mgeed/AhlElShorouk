//
//  LAstOederWeb.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 31/08/2021.
//

import UIKit
import WebKit

class LAstOederWeb: UIViewController {

    @IBOutlet weak var newswebview: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if #available(iOS 13.0, *) {
                    let appearance = UINavigationBarAppearance()
                    appearance.configureWithOpaqueBackground()
                    appearance.backgroundColor = UIColor(red:  0/255.0, green: 128/255.0, blue: 173/255.0, alpha: 100/100.0)
                  //  appearance.shadowColor = .red
                   // appearance.shadowImage = UIImage.color(.white)
                    navigationController?.navigationBar.standardAppearance = appearance;
                    navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
                }
        
        
        if Connectivity.isConnectedToInternet {
            print("Connected")
            
            let urL = URL(string: "https://m.facebook.com/elshorouk.city.union")!
            newswebview.load(URLRequest(url: urL))
            
            
            
        } else {
            
            print("No Internet")
            
            // the alert view for connection
            let alert = UIAlertController(title: "", message: "لا يوجد اتصال بالانترنت", preferredStyle: .alert)
            alert.view.subviews.first?.subviews.first?.subviews.first?.backgroundColor = UIColor.red
            alert.view.tintColor = UIColor.white
            
            
            self.present(alert, animated: true, completion: nil)
            
            // change to desired number of seconds (in this case 5 seconds)
            let when = DispatchTime.now() + 3
            DispatchQueue.main.asyncAfter(deadline: when){
                // your code with delay
                alert.dismiss(animated: true, completion: nil)
            }
        }
        
        
    }
    
    
    
    
}
