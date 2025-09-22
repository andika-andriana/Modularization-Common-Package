import UIKit

public final class ImageMemoryCache {
  public static let shared = ImageMemoryCache()

  private let cache = NSCache<NSString, UIImage>()

  private init() {
    cache.countLimit = 300
    cache.totalCostLimit = 50 * 1024 * 1024
  }

  public func image(for url: String) -> UIImage? {
    cache.object(forKey: url as NSString)
  }

  public func insert(_ image: UIImage, for url: String) {
    let cost = image.pngData()?.count ?? 1
    cache.setObject(image, forKey: url as NSString, cost: cost)
  }
}
