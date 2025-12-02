//
//  mabobaWWebview.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 23/07/2021.
//

import UIKit
import WebKit

class mabobaWWebview: UIViewController {
    
    var selectetNum = 0
    
    @IBOutlet weak var MabobaWWeb: WKWebView!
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
            
            print(selectetNum)
            
            loadThePAgeView()
            
            
            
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
    
    func loadThePAgeView (){
        
        showLoadingView(on: self.view)

        if (selectetNum == 0) {
            
            let ArabicLink = "https://alfapiatto.myres.me"
//            let ArabicLink = "https://ahlelshorouk.com/classifieds/سيارات"
            let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
            let encodedURL = NSURL(string: encodedLink!)! as URL
            MabobaWWeb.load(URLRequest(url: encodedURL))
            
        } else if (selectetNum == 1) {
            
            
            let ArabicLink = "https://ahlelshorouk.com/classifieds/عقار-للإيجار-"
            let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
            let encodedURL = NSURL(string: encodedLink!)! as URL
            MabobaWWeb.load(URLRequest(url: encodedURL))
            
        } else if (selectetNum == 2) {
            
            
            let ArabicLink = "https://ahlelshorouk.com/classifieds/عقار-للبيع"
            let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
            let encodedURL = NSURL(string: encodedLink!)! as URL
            MabobaWWeb.load(URLRequest(url: encodedURL))
            
        } else if (selectetNum == 3) {
            
            
            let ArabicLink = "https://ahlelshorouk.com/classifieds/معروض-للبيع"
            let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
            let encodedURL = NSURL(string: encodedLink!)! as URL
            MabobaWWeb.load(URLRequest(url: encodedURL))
            
        } else if (selectetNum == 4) {
            
            let ArabicLink = "https://ahlelshorouk.com/classifieds/تشطيبات-و-ديكورات"
            let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
            let encodedURL = NSURL(string: encodedLink!)! as URL
            MabobaWWeb.load(URLRequest(url: encodedURL))
        }
          
        self.hideLoadingView()

    }
    
}
