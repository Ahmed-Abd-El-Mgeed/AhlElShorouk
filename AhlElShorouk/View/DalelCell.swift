//
//  DalelCell.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 01/07/2021.
//

import UIKit

class DalelCell: UITableViewCell {

    
    @IBOutlet weak var pic: UIImageView!
    @IBOutlet weak var NAme: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    
    override func layoutSubviews() {
          super.layoutSubviews()
          //set the values for top,left,bottom,right margins
//          let margins = UIEdgeInsets(top: 20, left: 0, bottom: 20, right: 0)
//          contentView.frame = contentView.frame.inset(by: margins)
//       //   contentView.layer.cornerRadius = 8
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }

}
