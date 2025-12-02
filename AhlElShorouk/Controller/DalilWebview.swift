//
//  DalilWebview.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 02/07/2021.
//

import UIKit
import WebKit
import MapKit
import GoogleMobileAds


class DalilWebview: UIViewController, UIScrollViewDelegate , CLLocationManagerDelegate ,GADFullScreenContentDelegate {
    
    @IBOutlet weak var MAp: MKMapView!
    @IBOutlet weak var DalilWEb: WKWebView!
    var manager = CLLocationManager()
    
//    var Fhrs = 0
//    var tasok = 0
//    var Health = 0
//    var Tarfih = 0
//    var learn = 0
//    var money = 0
//    var cars = 0
//    var home = 0
//    var hdyakWeBsin = 0
//    var mgalatmtnoa = 0
//    var khdmatSh5sya = 0
//    var isnh2atWwe3karat = 0
    

    var Fhrs = 10
    var tasok = 13
    var Health = 18
    var Tarfih = 5
    var learn = 4
    var money = 2
    var cars = 4
    var home = 7
    var hdyakWeBsin = 2
    var mgalatmtnoa = 5
    var khdmatSh5sya = 7
    var isnh2atWwe3karat = 0
    
    private var interstitial: GADInterstitialAd?

    var receivedDatasingle = 0
    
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

        print("TRyiyy\(UserDefaults.standard.integer(forKey: "GetNumber"))")
        print("totlalArray\(Health)")
        print("Eshtaaa\(receivedDatasingle)")
        print("EshtaAaa\(Fhrs)")

        
        
        
        DalilWEb.scrollView.delegate = self
        
        
      //  navigationItem.backButtonTitle = ""
        
        let request = GADRequest()
        // ca-app-pub-1301460283904706/4138552276
        GADInterstitialAd.load(withAdUnitID:"",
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
        
        loadThePAgeView()
        
        // use Map
//        manager = CLLocationManager()
//        manager.delegate = self
//        manager.desiredAccuracy = kCLLocationAccuracyBest
//        manager.requestWhenInUseAuthorization()
//        manager.startUpdatingLocation()
       // MAp.setUserTrackingMode(MKUserTrackingMode.follow, animated: true)
        
        

            
        
     
        
        
    }
    
    
    /// Tells the delegate that the ad failed to present full screen content.
      func ad(_ ad: GADFullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
        print("Ad did fail to present full screen content.")
        
      
      }

      /// Tells the delegate that the ad presented full screen content.
      func adDidPresentFullScreenContent(_ ad: GADFullScreenPresentingAd) {
        print("Ad did present full screen content.")
      }

      /// Tells the delegate that the ad dismissed full screen content.
      func adDidDismissFullScreenContent(_ ad: GADFullScreenPresentingAd) {
        print("Ad did dismiss full screen content.")
      }

    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        let userLocation:CLLocation = locations[0]
        let latitude:CLLocationDegrees = 30.1362597
        let longitude:CLLocationDegrees = 31.6375225
        let latDelta:CLLocationDegrees = 0.05
        let lonDelta:CLLocationDegrees = 0.05
        let span:MKCoordinateSpan = MKCoordinateSpan(latitudeDelta: latDelta, longitudeDelta: lonDelta)
        let location:CLLocationCoordinate2D = CLLocationCoordinate2DMake(latitude, longitude)
        let region:MKCoordinateRegion = MKCoordinateRegion(center: location, span: span)
       
        MAp.setRegion(region, animated: false)

        let pin = MKPointAnnotation()
        pin.coordinate.latitude =  latitude
        pin.coordinate.longitude = longitude
        pin.title = ""
        MAp.addAnnotation(pin)
        
        print("AAAAAAAAAAAAA\(latitude)")
        print("ddddddddddddddddd\(longitude)")

    }
    
    @IBAction func GoToLocation(_ sender: Any) {
        
        let firstDateEntryDirectly = 30.1362597
        let secondtDateEntryDirectly = 31.6375225
      //  let thirdDateEntryDirectly = String(locationN!.split(separator: "|")[2])
        
        let latuide:CLLocationDegrees = Double(firstDateEntryDirectly)
        let longtuide:CLLocationDegrees = Double(secondtDateEntryDirectly)
        
        let regionDistance:CLLocationDistance = 1000;
        let Coordinates = CLLocationCoordinate2DMake(latuide,longtuide)
        let regionspan = MKCoordinateRegion(center: Coordinates,latitudinalMeters: regionDistance,longitudinalMeters: regionDistance)
        
        let options = [
            MKLaunchOptionsMapCenterKey: NSValue(mkCoordinate: regionspan.center),
            MKLaunchOptionsMapSpanKey: NSValue(mkCoordinateSpan: regionspan.span)]
        
        let placemark = MKPlacemark(coordinate: Coordinates)
        let mapitem = MKMapItem(placemark: placemark)
        
      //  mapitem.name = thirdDateEntryDirectly
        mapitem.openInMaps(launchOptions: options)
        
    }
    func loadThePAgeView (){
        
        showLoadingView(on: self.view)

        if (Fhrs == 10 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 0) {
            if (receivedDatasingle == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/جهاز-مدينة-الشروق-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if (receivedDatasingle == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/خطوط-الأتوبيسات-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if (receivedDatasingle == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مرور-وشرطة-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (receivedDatasingle == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/كهرباء-وانارة-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (receivedDatasingle == 4) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مياه-و-صرف-صحي"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (receivedDatasingle == 5) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مطافى-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (receivedDatasingle == 6) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/-نظافة-وغاز-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (receivedDatasingle  == 7) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/صحة-وتطعيمات-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (receivedDatasingle == 8) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/الشهر-العقارى-والسجل-المدنى-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (receivedDatasingle == 9) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/سنترال-وبريد-الشروق-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
            
            // end Of first Array
            
        } else if(tasok == 13 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 1) {
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/جواهرجية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مستلزمات-طبية-ومستحضرات-تجميل"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مولات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/هايبر-وسوبر-ماركت"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 4) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مطاعم-وكافيهات-وعصائر"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 5) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/لحوم-وطيور"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 6) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/أفران-وحلواني"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 7) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/فاكهة-و-خضروات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 8) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/منتجات-ألبان-ومثلجات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 9) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/نظارات-و-بصريات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 10) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/اكسسوارات-وهدايا-ولعب-أطفال"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 11) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/إليكترونيات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
            else if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 12) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/ملابس-وأحذية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
            
            // Second array end -------------------------------- >
            
            
        } else if(Health == 18 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 2) {
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-المخ-والأعصاب"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-بيطرية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-علاج-طبيعي"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-كلي-ومسالك-بولية-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 4) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مراكز-تجميل"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 5) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-الجراحة-العامة-والمناظير"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 6) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مستشفيات-ومجمع-عيادات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 7) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/صيدليات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 8) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/أشعة-وتحاليل"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 9) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-طب-الأطفال"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 10) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-نسا-وولادة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 11) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-طب-وجراحة-الفم-والأسنان"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
            else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 12) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-جلدية-وأمراض-تناسلية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 13) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-باطنة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
            }
            else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 14) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-عظام"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 15) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-العيون-والرمد"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 16) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-أنف-وأذن-وحنجرة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 17) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/عيادات-أمراض-السمنة-والنحافة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
            }
            
            // Third Array end ----------------------------------- ----------  >
        }  else if(Tarfih == 5 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 3) {
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/نوادي-وصالات-رياضية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/حدائق-وملاهي"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/سينمات-ومسارح"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/سفر-وسياحة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 4) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/قاعات-مناسبات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
            
        }
        // end fourth array ----------------------- >
        
        else if(learn == 4 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 4) {
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/جامعات-ومعاهد"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مدارس"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/حضانات-"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مكتبات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
        }
        // end of 5
        else if(money == 2 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 5) {
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/بنوك"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/ماكينات-الصراف-الآلي-ATM"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
        } // end of 6
        
        else if(cars == 4 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 6) {
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مراكز-بيع-وصيانة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/كهربائي-ميكانيكي-وكاوتش"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/قطع-غيار-وإكسسوار"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/محطات-البنزين"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
        } // end of 7
        
        else if(home == 7 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 7) {
            
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/سباك"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/كهربائي"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مغسلة-ومكوجي"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/أثاث-ومفروشات-وديكور"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 4) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/أجهزة-منزلية-وكهربائية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 5) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مستلزمات-وخدمات-المنزل"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 6) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مراكز-بيع-و-صيانة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
        } // enbd of 8
        else if(hdyakWeBsin == 2 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 8) {
            
            if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/نباتات-زينة-ومستلزمات-حدائق"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/لاندسكيب-وحمامات-سباحة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
        } // end 0f 9
        
        else if(mgalatmtnoa == 5 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 9) {
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/حيوانات-أليفة-وطيور-زينة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/دور-عبادة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/جمعيات-خيرية-وخدمات-الحج-والعمرة"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/شركات-وهيئات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 4) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/ميادين-ومحطات-الأتوبيس"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
        } // end of 10
        
        else if(khdmatSh5sya == 7 && (UserDefaults.standard.integer(forKey: "GetNumber")) == 10) {
            
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مدرسين"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/حلاق-وكوافير-ومصممي-مكياج"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/ترزي-وخياطة-ومصممي-أزياء"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/صنايعيه-وحرفيين"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 4) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/محامين"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 5) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/ليموزين-ومواصلات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 6) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/مأذون-شرعي"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
            
        
    }// end 0f 11
        else  {
            
            if (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 0) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/شركات-عقارية"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
                
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 1) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/معارض-و-شركات-البناء-والتشطيب"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 2) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/نقاش-ومبلط-وحداد"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            } else if  (UserDefaults.standard.integer(forKey: "ArraySingleItem") == 3) {
                
                let ArabicLink = "https://ahlelshorouk.com/dir/حدايد-وبويات"
                let encodedLink = ArabicLink.addingPercentEncoding(withAllowedCharacters: .urlFragmentAllowed)
                let encodedURL = NSURL(string: encodedLink!)! as URL
                DalilWEb.load(URLRequest(url: encodedURL))
                
            }
        } // end of 12
        self.hideLoadingView()
    }
    
    
    
    
    
}
