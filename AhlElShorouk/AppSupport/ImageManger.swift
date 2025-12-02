//
//  ImageManger.swift
//  AhlElShorouk
//
//  Created by Ahmed Abd El mged on 04/10/2021.
//



import UIKit
import Kingfisher
import Alamofire

public class ImagesManager {
    
    public static func setImagessssd(url: String, image: UIImageView){
        
//        let mUrl = "\(URLManager.imageURL)\(url)"
//        guard let urlString = mUrl.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
//            return
//        }
//        guard let url = URL(string: urlString) else {
//            return
//        }
//
//        let placeholderImage = UIImage(named: Config.placeHolder)
//        //let processor = RoundCornerImageProcessor(cornerRadius: 20)
//        image.kf.indicatorType = .activity
//        let resource = ImageResource(downloadURL: url, cacheKey:  urlString)
//        //image.kf.setImage(with: resource, placeholder: placeholderImage , options: [])
//        image.kf.setImage(with: resource, placeholder: placeholderImage, options: []) { (mImage, error, imageCacheType, imageUrl) in
//            if error != nil {
//                image.image = UIImage(named: Config.placeHolder)
//            }
//        }
    }
    
    public static func setImage(url: String, image: UIImageView){
        
      //  let url = URL(string: URLManager.imageURL + url)
        let url = URL(string: url)
        let processor = DownsamplingImageProcessor(size: image.bounds.size)
                     |> RoundCornerImageProcessor(cornerRadius: 0)
        image.kf.indicatorType = .activity
        image.kf.setImage(
            with: url,
            placeholder: UIImage(named: "LOGO"),
            options: [
                .processor(processor),
                .scaleFactor(UIScreen.main.scale),
                .transition(.fade(1)),
                .cacheOriginalImage
            ])
        {
            result in
            switch result {
            case .success(let value):
                print("Task done for: \(value.source.url?.absoluteString ?? "")")
            case .failure(let error):
                print("Job failed: \(error.localizedDescription)")
            }
        }
        
    }
    
    
    
    public static func downloadImage(url: String) -> UIImage{
        let defaultImage: UIImage = #imageLiteral(resourceName: "user")
        let mUrl = "\(url)"
        if let imageURL = URL(string: mUrl) {
            if let data = try? Data(contentsOf: imageURL) {
                if let image = UIImage(data: data) {
                    return image
                }
            }
        }
        return defaultImage
    }
}
