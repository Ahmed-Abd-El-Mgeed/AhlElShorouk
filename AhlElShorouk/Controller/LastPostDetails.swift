//
//  LastPostDetails.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 26/12/2021.
//

import UIKit
import Alamofire
import AlamofireImage
import GoogleMobileAds

class LastPostDetails: UIViewController ,UICollectionViewDelegate , UICollectionViewDataSource  , UICollectionViewDelegateFlowLayout , GADFullScreenContentDelegate  {
    
    
    private var interstitial: GADInterstitialAd?
    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()

    @IBOutlet weak var sliderCollectionView: UICollectionView!
    @IBOutlet weak var pageView: UIPageControl!
    @IBOutlet weak var details: UILabel!
    @IBOutlet weak var CallBtn: UIButton!
    @IBOutlet weak var faceBookLink: UIButton!
    @IBOutlet weak var getlocation: UIButton!
    
    
    
    var Tiiit :String?
    var Tttitle :String?
    var titleImage :String?
    var phone :String?
    var adress :String?
    var lat :String?
    var long :String?
    var faceBook :String?
    
    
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
    
    var timer = Timer()
    var counter = 0
    
    let offersimages: [UIImage] = [
    
        UIImage(named:"contact-us")!,
        UIImage(named:"Feb21_19_1218814245")!,
        UIImage(named:"contact-us")!,
        UIImage(named:"contact-us")!,
        UIImage(named:"Second")!,
    
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        self.navigationItem.title = "\(Tiiit!)"

        
        //  banner
        banner.rootViewController = self
        view.addSubview(banner)
        // vedio ad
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
        
       
        
        // array test
        print("the number of image\(pic10)")
        
        theTestArray.append(ScrollArray(IMG:titleImage!))
        theTestArray.append(ScrollArray(IMG:pic1!))
        theTestArray.append(ScrollArray(IMG:pic2!))
        theTestArray.append(ScrollArray(IMG:pic3!))
        theTestArray.append(ScrollArray(IMG:pic4!))
        theTestArray.append(ScrollArray(IMG:pic5!))
        theTestArray.append(ScrollArray(IMG:pic6!))
        theTestArray.append(ScrollArray(IMG:pic7!))
        theTestArray.append(ScrollArray(IMG:pic8!))
        theTestArray.append(ScrollArray(IMG:pic9!))
        theTestArray.append(ScrollArray(IMG:pic10!))
        
        print("thenumberofArra\(theTestArray.count)")
        
        // collection image slider
        sliderCollectionView.delegate = self
        sliderCollectionView.dataSource = self
        sliderCollectionView.reloadData()
     //   sliderCollectionView.isPagingEnabled = true
        pageView.numberOfPages = offersimages.count
        pageView.currentPage = 0
        DispatchQueue.main.async {
              self.timer = Timer.scheduledTimer(timeInterval: 3.0, target: self, selector: #selector(self.changeImage), userInfo: nil, repeats: true)
           }

       // data in view
        
        details.text = Tttitle
        details.attributedText = Tttitle?.htmlToAttributedString
        CallBtn.setTitle("\(phone!)", for: .normal)
        getlocation.setTitle("\(adress!)", for: .normal)
        faceBookLink.setTitle("\(faceBook!)", for: .normal)
      
        
        
        
    }
    
    override func viewDidLayoutSubviews() {
        
        CallBtn.titleLabel?.font = UIFont.systemFont(ofSize: 15)
        getlocation.titleLabel?.font = UIFont.systemFont(ofSize: 15)
        faceBookLink.titleLabel?.font = UIFont.systemFont(ofSize: 15)
        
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
 
    
    @IBAction func Cop() {
        
        UIPasteboard.general.string = details.text

    }
    
    @objc func changeImage() {
             
         if counter < offersimages.count {
              let index = IndexPath.init(item: counter, section: 0)
              self.sliderCollectionView.scrollToItem(at: index, at: .centeredHorizontally, animated: true)
              pageView.currentPage = counter
              counter += 1
         } else {
              counter = 0
              let index = IndexPath.init(item: counter, section: 0)
              self.sliderCollectionView.scrollToItem(at: index, at: .centeredHorizontally, animated: false)
               pageView.currentPage = counter
               counter = 1
           }
      }
    
    
    
    
    
    
    @IBAction func CallAction(_ sender: Any) {
        
//        let splits = phone?.components(separatedBy: " ")
//        let space = splits?[0]
//        let NUmber = splits?[1]
//        print("XXXXx\(NUmber!)")
//        print("XXXXx\(phone!)")
        
        if let url = NSURL(string: "tel://\(phone!)"), UIApplication.shared.canOpenURL(url as URL)
        {
            UIApplication.shared.openURL(url as URL)
        }
        
    }
    
    @IBAction func FaceBookAction(_ sender: Any) {
        
        print("XXXXXXx\(faceBook)")
        
        UIApplication.shared.open(URL(string:"\(faceBook!)")!)
        
    }
    
    
    
    @IBAction func GoToderiction(_ sender: Any) {
        
        let lat = lat
        let long = long
        let string = "https://www.google.com/maps/dir/?api=1&destination=\(lat!),\(long!)"
        let encoded = string.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        let url = URL(string: encoded)!
        UIApplication.shared.open(url)
        

        
    }
    
    
    
    @IBAction func GOTo(_ sender: Any) {
   
        let lat = lat
        let long = long
        let string = "https://www.google.com/maps/dir/?api=1&destination=\(lat!),\(long!)"
        let encoded = string.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        let url = URL(string: encoded)!
        UIApplication.shared.open(url)
        

    
    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return theTestArray.count
     }
     
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
    
    
     func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
      
          // get a reference to our storyboard cell
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath as IndexPath) as! ScrollImageCill

   
        // cell.img.image = theTestArray[indexPath.item].
          
         
         Alamofire.request("\(theTestArray[indexPath.row].IMG)").responseImage { response in
             debugPrint(response)
             
             if let imageE = response.result.value {
                 cell.img.image = imageE
                 
             }
         }
         
      
            return cell
        
       
     }
    
        
        func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

                
              
            
    }
    

 

}
