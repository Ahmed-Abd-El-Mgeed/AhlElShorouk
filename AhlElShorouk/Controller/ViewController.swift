//
//  ViewController.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 23/06/2021.
//

import UIKit
import MessageUI
import GoogleMobileAds

class ViewController: BaseViewController , UICollectionViewDelegate , UICollectionViewDataSource  , UICollectionViewDelegateFlowLayout , MFMailComposeViewControllerDelegate , GADFullScreenContentDelegate  {
    
    @IBOutlet weak var lastOffer: UIButton!
    @IBOutlet weak var ImageCollection: UICollectionView!
    
    private var interstitial: GADInterstitialAd?
    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"
        
        //  ca-app-pub-1301460283904706/3922675120
        // google ttst = ca-app-pub-3940256099942544/6300978111
        
        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()
    
    
    var images = [ UIImage(named: "WhatsApp Image 2021-08-23 at 15.34.03") ,
                   UIImage(named: "WhatsApp Image 2021-08-23 at 15.34.02") ,
                   UIImage(named: "WhatsApp Image 2021-08-23 at 15.34.03-2")  ,
                   UIImage(named: "WhatsApp Image 2021-08-23 at 15.34.03-3"),
                   UIImage(named: "WhatsApp Image 2021-08-23 at 15.34.01")
    ]
    
    var timer = Timer()
    var counter = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationController?.navigationBar.tintColor = UIColor.white
        
        UserDefaults.standard.removeObject(forKey: "New")
        
        // navigationController?.navigationBar.topItem?.title = "بوابة أهل الشروق"
        
        //        let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 38, height: 38))
        //        imageView.contentMode = .scaleAspectFit
        //          let image = UIImage(named: "SplashImg")
        //          imageView.image = image
        //          navigationItem.titleView = imageView
        
//        let request = GADRequest()
//        GADInterstitialAd.load(withAdUnitID:"ca-app-pub-1301460283904706/4138552276",
//                               request: request,
//                               completionHandler: { [self] ad, error in
//            if let error = error {
//                print("Failed to load interstitial ad with error: \(error.localizedDescription)")
//                return
//            }
//            interstitial = ad
//            interstitial?.present(fromRootViewController: self)
//            interstitial?.fullScreenContentDelegate = self
//            
//        })
        
        //    ImageCollection.isPagingEnabled = true
        
        addSlideMenuButton()
        ImageCollection.reloadData()
        
        DispatchQueue.main.async {
            self.timer = Timer.scheduledTimer(timeInterval: 5.0, target: self, selector: #selector(self.changeImage), userInfo: nil, repeats: true)
        }
        
        for family in UIFont.familyNames {
            
            let sName: String = family as String
            print("family: \(sName)")
            
            for name in UIFont.fontNames(forFamilyName: sName) {
                print("name: \(name as String)")
            }
        }
        
    }
    
    
    
    override func viewWillAppear(_ animated: Bool) {
        
        
        //           let navBarColor = navigationController!.navigationBar
        //           navBarColor.barTintColor =
        //               UIColor(red:  0/255.0, green: 128/255.0, blue: 173/255.0, alpha: 100/100.0)
        //           self.navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        //
        //
        //
        
        
        
        
        
        if #available(iOS 13.0, *) {
            let appearance = UINavigationBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor(red:  0/255.0, green: 128/255.0, blue: 173/255.0, alpha: 100/100.0)
            //  appearance.shadowColor = .red
            // appearance.shadowImage = UIImage.color(.white)
            navigationController?.navigationBar.tintColor = .white
            navigationController?.navigationBar.standardAppearance = appearance;
            navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
        }
        
        
        ImageCollection.layer.cornerRadius = 15.0
        ImageCollection.layer.masksToBounds = true
        
        
        //      lastOffer.titleLabel?.adjustsFontForContentSizeCategory = true
        //      lastOffer.titleLabel?.font = UIFont.init(name: "Cairo-Bold", size:50)
        
        banner.rootViewController = self
        view.addSubview(banner)
        
        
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
//    func ad(_ ad: GADFullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
//        print("Ad did fail to present full screen content.")
//        
//        
//    }
//    
//    /// Tells the delegate that the ad presented full screen content.
//    func adDidPresentFullScreenContent(_ ad: GADFullScreenPresentingAd) {
//        print("Ad did present full screen content.")
//    }
//    
//    /// Tells the delegate that the ad dismissed full screen content.
//    func adDidDismissFullScreenContent(_ ad: GADFullScreenPresentingAd) {
//        print("Ad did dismiss full screen content.")
//    }
    
    // CatButton
    
    @IBAction func Dalil(_ sender: Any) {
        
        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let newViewController = storyBoard.instantiateViewController(withIdentifier: "tabBar") as! tabBar
        newViewController.modalPresentationStyle = .fullScreen
        newViewController.indexNum = 3
        self.present(newViewController, animated: true, completion: nil)
        
    }
    
    
    @IBAction func News(_ sender: Any) {
        
        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let newViewController = storyBoard.instantiateViewController(withIdentifier: "tabBar") as! tabBar
        newViewController.modalPresentationStyle = .fullScreen
        newViewController.indexNum = 4
        self.present(newViewController, animated: true, completion: nil)
        
    }
    
    
    @IBAction func Maboba(_ sender: Any) {
        
        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let newViewController = storyBoard.instantiateViewController(withIdentifier: "tabBar") as! tabBar
        newViewController.modalPresentationStyle = .fullScreen
        newViewController.indexNum = 1
        self.present(newViewController, animated: true, completion: nil)
        
    }
    @IBAction func VedioYOUTube(_ sender: Any) {
        
        
        UIApplication.shared.open(URL(string: "https://www.youtube.com/watch?v=Zb4UAFsbLX0")!)
        
        
        
    }
    
    
    @IBAction func LastofferAction(_ sender: Any) {
        UIApplication.shared.open(URL(string: "https://m.facebook.com/elshorouk.city.union")!)
    }
    
    
    @objc func changeImage() {
        
        if counter < images.count {
            let index = IndexPath.init(item: counter, section: 0)
            self.ImageCollection.scrollToItem(at: index, at: .centeredHorizontally, animated: true)
            
            counter += 1
        } else {
            counter = 0
            let index = IndexPath.init(item: counter, section: 0)
            self.ImageCollection.scrollToItem(at: index, at: .centeredHorizontally, animated: false)
            
            counter = 1
        }
    }
    
    
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CelL", for: indexPath as IndexPath) as! CollectionCellAd
        
        
        cell.Pic.image = images[indexPath.item]
        
        return cell
        
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let width: CGFloat = (view.frame.width / 1)
        let hight: CGFloat = 200
        //let hight: CGFloat = view.frame.height * 0.30
        return CGSize(width: width, height: hight)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    //    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
    //
    //       // return CGSize(width: size. , height: view.frame.height)
    //        let size = ImageCollection.frame.size
    //        return CGSize(width: size.width , height: size.height)
    //
    //
    //      }
    //
    //
    //
    //
    //    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
    //        return 0.0
    //    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        
        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let newViewController = storyBoard.instantiateViewController(withIdentifier: "AdWWithAs") as! AdWWithAs
        newViewController.modalPresentationStyle = .fullScreen
        // self.present(newViewController, animated: true, completion: nil)
        self.navigationController?.pushViewController(newViewController, animated: true)
        
        
        
        
    }
    
    
}


