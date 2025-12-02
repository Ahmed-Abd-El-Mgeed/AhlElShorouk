//
//  AzkarViewData.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 10/10/2021.
//

import UIKit
import GoogleMobileAds


class AzkarViewData: UIViewController , UICollectionViewDelegate , UICollectionViewDataSource  , UICollectionViewDelegateFlowLayout , GADFullScreenContentDelegate {

    @IBOutlet weak var AzkarColl: UICollectionView!
    
    let loadzkrdata = DataLoader().zkrLoad
    
    var arrayofazkarelsbah = [azkarElsbah]()
    var arrayofazkarMsa = [azkarElMsa2]()
    var arrayofazkarsala = [azkarElSala]()
    var arrayofazkaraftersala = [Azkarb3delsala]()
    var arrayofazkarnom = [azkarelnoomm]()
    var arrayofazkarelsy7an = [azkarels7yan]()

    
    private var interstitial: GADInterstitialAd?
    private let banner :GADBannerView = {
        
        let banner = GADBannerView()
        banner.adUnitID = "ca-app-pub-1301460283904706/3922675120"

        banner.load(GADRequest())
        banner.backgroundColor = .secondarySystemBackground
        return banner
        
        
    }()


    
    var verificationId = String()

    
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
        

        self.navigationItem.title = "أذكار الصباح"
        
        AzkarColl.delegate = self
        AzkarColl.dataSource = self
        AzkarColl.isPagingEnabled = true
        
        azkarelsbah()
        azkarelMsah()
        ofazkarElsala()
        ofazkaraftersala()
        elNoom()
        azkarelsy7aan()

        
      print("XXXXXX\(verificationId)")
        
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


    func azkarelsbah(){
          
          var number = 1

          while number <= 33 {
              //  print(number)
              for datess in loadzkrdata {
                  if datess.Order == number  && datess.id == 4 {
                    arrayofazkarelsbah.append(azkarElsbah(Header:datess.Header! , Footer: datess.Footer!, Body: datess.Body! ,Order: datess.Order!, Repeat :datess.Repeat! ))
                          

                           break
                  }
                  
              }
             number += 1
          }

      
   
  }
    
    func azkarelMsah() {
  
        var number = 1

        while number <= 30 {
           
            for datess in loadzkrdata {
                if datess.Order == number  && datess.id == 5 {
                    arrayofazkarMsa.append(azkarElMsa2(Header:datess.Header! , Footer: datess.Footer!, Body: datess.Body! ,Order: datess.Order!, Repeat :datess.Repeat! ))
                   
                         break
                }
                
            }
           number += 1
        }
    }
    
    func ofazkarElsala(){

        
        var number = 1

        while number <= 38 {
           
            for datess in loadzkrdata {
                if datess.Order == number  && datess.id == 6 {
                    arrayofazkarsala.append(azkarElSala(Header:datess.Header! , Footer: datess.Footer!, Body: datess.Body! ,Order: datess.Order!, Repeat :datess.Repeat! ))
                         break
                }
                
            }
           number += 1
        }

    }
    
    func ofazkaraftersala(){
       

        
        var number = 1

        while number <= 15 {
           
            for datess in loadzkrdata {
                if datess.Order == number  && datess.id == 7 {
                    arrayofazkaraftersala.append(Azkarb3delsala(Header:datess.Header! , Footer: datess.Footer!, Body: datess.Body! ,Order: datess.Order!, Repeat :datess.Repeat! ))
                         break
                }
                
            }
           number += 1
        }
       
    }
    
    func elNoom(){

            var number = 1

            while number <= 3 {
            
                for datess in loadzkrdata {
                    if datess.Order == number  && datess.id == 8 {
                        arrayofazkarnom.append(azkarelnoomm(Header:datess.Header! , Footer: datess.Footer!, Body: datess.Body! ,Order: datess.Order!, Repeat :datess.Repeat! ))
      
                             break
                    }
                    
                }
               number += 1
            }
       }
    
    
    func azkarelsy7aan(){

            var number = 1

            while number <= 3 {
            
                for datess in loadzkrdata {
                    if datess.Order == number  && datess.id == 9 {
                        arrayofazkarelsy7an.append(azkarels7yan(Header:datess.Header! , Footer: datess.Footer!, Body: datess.Body! ,Order: datess.Order!, Repeat :datess.Repeat! ))
      
                             break
                    }
                    
                }
               number += 1
            }


    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if verificationId == "SBAH"{
        return arrayofazkarelsbah.count
            
        }else if verificationId == "MSAH" {
            return arrayofazkarMsa.count
        }
        else if verificationId == "SALAH" {
            return arrayofazkarsala.count
        }
        else if verificationId == "AFTERSALAH" {
            return arrayofazkaraftersala.count
        }
        else if verificationId == "AZKARNOM" {
            return arrayofazkarnom.count
        }
        else {
            
            return arrayofazkarelsy7an.count
        }
       
    }
     
     
     func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
      
          // get a reference to our storyboard cell
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SbahCell", for: indexPath as IndexPath) as! azkarCollectionViewCell


         
         
         if (verificationId == "SBAH") {
             
             cell.haeder.text = arrayofazkarelsbah[indexPath.item].Header
             cell.Body.text = arrayofazkarelsbah[indexPath.item].Body
             cell.fotr.text = arrayofazkarelsbah[indexPath.item].Footerr
          
             
             let repatE = arrayofazkarelsbah[indexPath.item].Repeat
             
             if repatE == 1  {
                 
             cell.butonCount.isHidden = true
                 
             } else {
                 
             cell.butonCount.isHidden = false
             cell.counter.text = (" العدد : \(arrayofazkarelsbah[indexPath.item].Repeat)")
              
             UserDefaults.standard.set(repatE, forKey: "repater")
             }
         }
         else if (verificationId == "MSAH") {
             
             cell.haeder.text = arrayofazkarMsa[indexPath.item].Header
             cell.Body.text = arrayofazkarMsa[indexPath.item].Body
             cell.fotr.text = arrayofazkarMsa[indexPath.item].Footer
          
             
             let repatE = arrayofazkarMsa[indexPath.item].Repeat
             
             if repatE == 1  {
                 
             cell.butonCount.isHidden = true
                 
             } else {
                 
             cell.butonCount.isHidden = false
             cell.counter.text = (" العدد : \(arrayofazkarMsa[indexPath.item].Repeat)")
              
             UserDefaults.standard.set(repatE, forKey: "repater")
             }
         }
         else if (verificationId == "SALAH") {
             
             cell.haeder.text = arrayofazkarsala[indexPath.item].Header
             cell.Body.text = arrayofazkarsala[indexPath.item].Body
             cell.fotr.text = arrayofazkarsala[indexPath.item].Footer
          
             
             let repatE = arrayofazkarsala[indexPath.item].Repeat
             
             if repatE == 1  {
                 
             cell.butonCount.isHidden = true
                 
             } else {
                 
             cell.butonCount.isHidden = false
             cell.counter.text = (" العدد : \(arrayofazkarsala[indexPath.item].Repeat)")
              
             UserDefaults.standard.set(repatE, forKey: "repater")
             }
         }
         else if (verificationId == "AFTERSALAH") {
             
             cell.haeder.text = arrayofazkaraftersala[indexPath.item].Header
             cell.Body.text = arrayofazkaraftersala[indexPath.item].Body
             cell.fotr.text = arrayofazkaraftersala[indexPath.item].Footer
          
             
             let repatE = arrayofazkaraftersala[indexPath.item].Repeat
             
             if repatE == 1  {
                 
             cell.butonCount.isHidden = true
                 
             } else {
                 
             cell.butonCount.isHidden = false
             cell.counter.text = (" العدد : \(arrayofazkaraftersala[indexPath.item].Repeat)")
              
             UserDefaults.standard.set(repatE, forKey: "repater")
             }
         }
         else if (verificationId == "AZKARNOM") {
             
             cell.haeder.text = arrayofazkarnom[indexPath.item].Header
             cell.Body.text = arrayofazkarnom[indexPath.item].Body
             cell.fotr.text = arrayofazkarnom[indexPath.item].Footer
          
             
             let repatE = arrayofazkarnom[indexPath.item].Repeat
             
             if repatE == 1  {
                 
             cell.butonCount.isHidden = true
                 
             } else {
                 
             cell.butonCount.isHidden = false
             cell.counter.text = (" العدد : \(arrayofazkarnom[indexPath.item].Repeat)")
              
             UserDefaults.standard.set(repatE, forKey: "repater")
             }
         }
         else  {
             
             cell.haeder.text = arrayofazkarelsy7an[indexPath.item].Header
             cell.Body.text = arrayofazkarelsy7an[indexPath.item].Body
             cell.fotr.text = arrayofazkarelsy7an[indexPath.item].Footer
          
             
             let repatE = arrayofazkarelsy7an[indexPath.item].Repeat
             
             if repatE == 1  {
                 
             cell.butonCount.isHidden = true
                 
             } else {
                 
             cell.butonCount.isHidden = false
             cell.counter.text = (" العدد : \(arrayofazkarelsy7an[indexPath.item].Repeat)")
              
             UserDefaults.standard.set(repatE, forKey: "repater")
             }
         }
        
      

            return cell
        
       
     }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
  
        return CGSize(width:view.frame.width  , height: view.frame.height)
        
        
      }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
        
        func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
            
         
            
            
        }


}
