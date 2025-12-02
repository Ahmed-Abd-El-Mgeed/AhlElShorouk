//
//  newDetails.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 05/10/2021.
//

import UIKit
import GoogleMobileAds

class newDetails: UIViewController , GADFullScreenContentDelegate , UIScrollViewDelegate  {

    
    
    private var interstitial: GADInterstitialAd?
    
    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    
    var Tttitle :String?
    var titleImage :String?
    
    
    
    var pic1 :String?
    var pic2 :String?
    var pic3 :String?
    var pic4 :String?
    var pic5 :String?
    var pic6 :String?
    var pic7 :String?
    var pic8 :String?
    var pic9 :String?
    var pic10 :String?
    
    var theTestArray = [ScrollArray]()
    
    
    @IBOutlet weak var scrollview: UIScrollView!
    @IBOutlet weak var IMAGE: UIImageView!
    @IBOutlet weak var NESTIT: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        if let myString = UIPasteboard.general.string {
//            Tttitle.insertText(myString)
//        }
        
//        print("the number of image\(pic10)")
//        
//        
//        theTestArray.append(ScrollArray(IMG:pic1!))
//        theTestArray.append(ScrollArray(IMG:pic2!))
//        theTestArray.append(ScrollArray(IMG:pic3!))
//        theTestArray.append(ScrollArray(IMG:pic4!))
//        theTestArray.append(ScrollArray(IMG:pic5!))
//        theTestArray.append(ScrollArray(IMG:pic6!))
//        theTestArray.append(ScrollArray(IMG:pic7!))
//        theTestArray.append(ScrollArray(IMG:pic8!))
//        theTestArray.append(ScrollArray(IMG:pic9!))
//        theTestArray.append(ScrollArray(IMG:pic10!))
//        
//        print("thenumberofArra\(theTestArray.count)")
        
        
        UIPasteboard.general.string = NESTIT.text
        
        let pasteboard = UIPasteboard.general
         pasteboard.string = NESTIT.text

        
        //x
        let request = GADRequest()
        GADInterstitialAd.load(withAdUnitID:"ca-app-pub-1301460283904706/4138552276",
                                    request: request,
                          completionHandler: { [self] ad, error in
                            if let error = error {
                              print("Failed to load interstitial ad with error: \(error.localizedDescription)")
                              return
                            }
                            interstitial = ad
                            interstitial?.present(fromRootViewController: self)
                            interstitial?.fullScreenContentDelegate = self

                          })
        
        
        if #available(iOS 13.0, *) {
                    let appearance = UINavigationBarAppearance()
                    appearance.configureWithOpaqueBackground()
                    appearance.backgroundColor = UIColor(red:  0/255.0, green: 128/255.0, blue: 173/255.0, alpha: 100/100.0)
                  //  appearance.shadowColor = .red
                   // appearance.shadowImage = UIImage.color(.white)
                    navigationController?.navigationBar.standardAppearance = appearance;
                    navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
                }
        

        self.navigationController?.navigationBar.tintColor = UIColor.white

        banner.rootViewController = self
        view.addSubview(banner)
        
    

        let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 38, height: 38))
        imageView.contentMode = .scaleAspectFit
          let image = UIImage(named: "SplashImg")
          imageView.image = image
          navigationItem.titleView = imageView
        
        
        NESTIT.text = Tttitle
        NESTIT.attributedText = Tttitle?.htmlToAttributedString
        NESTIT.textAlignment = .right
        
        let url = URL(string: titleImage!)
        showLoadingView(on: self.view)
        let data = try? Data(contentsOf: url!) //make sure your image in this url does exist, otherwise unwrap in a if let check / try-catch
        IMAGE.image = UIImage(data: data!)
        self.hideLoadingView()
        
        
//        var sentence = "This is a simple sentence"
//        let wordToRemove = "simple"
//
//
//        if let range = sentence.range(of: wordToRemove) {
//           sentence.removeSubrange(range)
//        }
//
//        print(sentence)
//
        
//
//        var sentence = Tttitle?.htmlToAttributedString
//        sentence = ((sentence.components(separatedBy: NSCharacterSet.decimalDigits)) as NSArray).componentsJoined(by: "")
//        let wordToRemove = "p>"
//
//
//        if let range = sentence.range(of: wordToRemove) {
//           sentence.removeSubrange(range)
//        }

      //  print(sentence)
        
//
//        self.scrollview.minimumZoomScale = 1.0
//        self.scrollview.maximumZoomScale = 6.0
//
//
      

    }
    
 

    override func viewDidLayoutSubviews() {
        let height = CGFloat(50)
        //Step 1
       banner.translatesAutoresizingMaskIntoConstraints = false

        //Step 2
        self.view.addSubview(banner)

        //Step 3
        NSLayoutConstraint.activate([

           banner.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor),
           banner.trailingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.trailingAnchor),
           banner.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor,constant: -height),
           banner.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor),
            ])

    }
    
    
    /// Tells the delegate that the ad failed to present full screen content.
//      func ad(_ ad: GADFullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
//        print("Ad did fail to present full screen content.")
//        
//      
//      }
//
//      /// Tells the delegate that the ad presented full screen content.
//      func adDidPresentFullScreenContent(_ ad: GADFullScreenPresentingAd) {
//        print("Ad did present full screen content.")
//      }
//
//      /// Tells the delegate that the ad dismissed full screen content.
//      func adDidDismissFullScreenContent(_ ad: GADFullScreenPresentingAd) {
//        print("Ad did dismiss full screen content.")
//      }
    
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return self.IMAGE
    }
 

}


extension String {
    var htmlToAttributedString: NSAttributedString? {
        guard let data = data(using: .utf8) else { return nil }
        do {
            return try NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding:String.Encoding.utf8.rawValue], documentAttributes: nil)
        } catch {
            return nil
        }
    }
    var htmlToString: String {
        return htmlToAttributedString?.string ?? ""
    }
}




extension newDetails: UITextFieldDelegate {

    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        return false //prevents editing
    }

}
