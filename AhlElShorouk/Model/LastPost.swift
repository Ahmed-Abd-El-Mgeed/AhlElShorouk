//
//  LastPost.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 28/11/2021.
//

import Foundation



// MARK: - Welcome
struct LastPostModel: Codable {
    let status: String
    let error: Bool
    let message: String
    let data: DataCla
}

// MARK: - DataClass
struct DataCla: Codable {
    let latest, posts: [Latesttt]
}

// MARK: - Latest
struct Latesttt: Codable {
    let id, titleAr: String
    let pic: String
    let cid, type, textAr, descAr: String
    let keywordAr, file, active, date: String
    let views, urlTitleAr, lat2, lng2: String
    let addressAr, tel: String
    let pic1, pic2: String
    let pic3, pic4, pic5, pic6: String
    let pic7, pic8, pic9, pic10: String
    let fb, price, email, gRecaptchaResponse: String

    enum CodingKeys: String, CodingKey {
        case id
        case titleAr = "title_ar"
        case pic, cid, type
        case textAr = "text_ar"
        case descAr = "desc_ar"
        case keywordAr = "keyword_ar"
        case file, active, date, views
        case urlTitleAr = "url_title_ar"
        case lat2, lng2
        case addressAr = "address_ar"
        case tel, pic1, pic2, pic3, pic4, pic5, pic6, pic7, pic8, pic9, pic10, fb, price, email
        case gRecaptchaResponse = "g-recaptcha-response"
    }
}
