//
//  wzayefTest.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 21/10/2021.
//

import UIKit

class wzayefTest: UIViewController {
    var Tttitle :String?
    var titleImage :String?
    @IBOutlet weak var img: UIImageView!
    
    @IBOutlet weak var lab: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("XXXXXx\(Tttitle)")
        showLoadingView(on: self.view)
        lab.text = Tttitle
//        let url = URL(string: titleImage!)
//        let data = try? Data(contentsOf: url!) //make sure your image in this url does exist, otherwise unwrap in a if let check / try-catch
//        imge.image = UIImage(data: data!)
        self.hideLoadingView()

    }
    

   

}
