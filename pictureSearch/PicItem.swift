//
//  PicItem.swift
//  pictureSearch
//
//  Created by Асылхан Дильназ on 13.02.2026.
//

import Foundation
import SwiftyJSON

struct PicItem {
    var user = ""
    var previewURL = ""
    var pageURL = ""
    var likes = 0
    
    
    init(json: JSON) {
        if let item = json["user"].string {
            user = item
        }
        if let item = json["previewURL"].string {
            previewURL = item
        }
        self.likes = json["likes"].intValue
        
        if let item = json["pageURL"].string {
            pageURL = item
        }
    }
}
