//
//  DalilTesT.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 21/10/2021.
//

import UIKit

class DalilTesT: UIViewController {
    var Tttitle :String?
    var titleImage :String?
    @IBOutlet weak var imge: UIImageView!
    @IBOutlet weak var Lab: UILabel!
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
        
        print("XXXXXx\(Tttitle)")
        showLoadingView(on: self.view)
        Lab.text = Tttitle
//        let url = URL(string: titleImage!)
//        let data = try? Data(contentsOf: url!) //make sure your image in this url does exist, otherwise unwrap in a if let check / try-catch
//        imge.image = UIImage(data: data!)
        self.hideLoadingView()
    }
    



}
