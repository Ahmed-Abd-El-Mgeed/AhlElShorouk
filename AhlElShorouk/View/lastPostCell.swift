//
//  lastPostCell.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 28/11/2021.
//

import UIKit

class lastPostCell: UITableViewCell {

    
    
    @IBOutlet weak var ImagEe: UIImageView!
    
    @IBOutlet weak var titleLast: UILabel!
    
    @IBOutlet weak var adrees: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        
        //set the values for top,left,bottom,right margins
//        let margins = UIEdgeInsets(top: 0, left: 0, bottom: 10, right: 0)
//        contentView.frame = contentView.frame.inset(by: margins)
//        let padding = UIEdgeInsets(top: 0, left: 0, bottom: 10, right: 0)
//        bounds = bounds.inset(by: padding)
        
        contentView.frame = contentView.frame.inset(by: UIEdgeInsets(top: 10, left: 0, bottom: 10, right: 0))

        
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
