//
//  WzayefFrom.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 09/07/2021.
//

import UIKit
import WebKit


class WzayefFrom: UIViewController {

    
    @IBOutlet weak var Wzifa: WKWebView!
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
        
        navigationController?.navigationBar.tintColor = .white

     print(UserDefaults.standard.integer(forKey: "ArraySingeWzayef"))
        
        
        if Connectivity.isConnectedToInternet {
            print("Connected")
            
          

            showLoadingView(on: self.view)

            if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 0){
                
                
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-مال-ومحاسبة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
            }
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-متنوعة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
                
            }
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-تعليم-وتدريس"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
                
            }
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 3) {
                
             
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-صحافة-واعلام"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
            }
            
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 4) {
                
             
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-طب-وصحة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
            }
            
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 5) {
                
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-هندسة-وإنشاءات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
                
            }
            
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 6) {
                
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-تكنولوجيا"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
            }
            
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 7) {
                
             
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-قانونية-واستشارية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
            }
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 8) {
                
                let ArabicLink = "https://ahlelshorouk.com/jobs/إدارية-وإشرافية-ومكتبية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
            }
            
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 9) {
                
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-بيع-وتسويق"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
                
            }
            
            else if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 10) {
                
             
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-حرفية-وتقنية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
            }
            
            
            else  if (UserDefaults.standard.integer(forKey: "ArraySingeWzayef") == 11) {
                
                let ArabicLink = "https://ahlelshorouk.com/jobs/وظائف-خدمية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                Wzifa.load(URLRequest(url: encodedURL))
                
            }
            self.hideLoadingView()

            
//        
//            
            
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
