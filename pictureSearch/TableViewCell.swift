//
//  TableViewCell.swift
//  pictureSearch
//
//  Created by Асылхан Дильназ on 13.02.2026.
//

import UIKit
import SDWebImage

class TableViewCell: UITableViewCell {
    
    @IBOutlet weak var previewImageView: UIImageView!
    
    @IBOutlet weak var userLabel: UILabel!
    
    @IBOutlet weak var likesLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setData(picture: PicItem){
        userLabel.text = picture.user
        likesLabel.text = "likes:  \(picture.likes)" 
        
        previewImageView.sd_setImage(with: URL(string: picture.previewURL))
    }

}
