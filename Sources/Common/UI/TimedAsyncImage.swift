import SwiftUI
import UIKit

public struct TimedAsyncImage: View {
  private let urlString: String?
  private let timeout: TimeInterval
  private let cornerRadius: CGFloat
  private let contentMode: ContentMode
  private let frameWidth: CGFloat?
  private let frameHeight: CGFloat?
  private let useCache: Bool

  private enum Phase {
    case empty
    case success(Image)
    case failure
  }
  @State private var phase: Phase = .empty

  public init(
    urlString: String?,
    timeout: TimeInterval = 5,
    cornerRadius: CGFloat = 8,
    contentMode: ContentMode = .fill,
    frameWidth: CGFloat? = 80,
    frameHeight: CGFloat? = 80,
    useCache: Bool = true
  ) {
    self.urlString = urlString
    self.timeout = timeout
    self.cornerRadius = cornerRadius
    self.contentMode = contentMode
    self.frameWidth = frameWidth
    self.frameHeight = frameHeight
    self.useCache = useCache
  }

  public var body: some View {
    Group {
      switch phase {
      case .empty:
        ProgressView().frame(width: frameWidth, height: frameHeight)
      case .success(let image):
        image.resizable()
          .aspectRatio(contentMode: contentMode)
          .frame(width: frameWidth, height: frameHeight)
          .clipped()
          .cornerRadius(cornerRadius)
      case .failure:
        Image(systemName: "photo")
          .resizable()
          .scaledToFit()
          .frame(width: frameWidth, height: frameHeight)
          .foregroundColor(.gray)
          .cornerRadius(cornerRadius)
      }
    }
    .task(id: urlString) {
      await load()
    }
  }

  private func load() async {
    guard let urlString, let url = URL(string: urlString) else {
      await MainActor.run { phase = .failure }
      return
    }

    if useCache, let cached = ImageMemoryCache.shared.image(for: urlString) {
      await MainActor.run { phase = .success(Image(uiImage: cached)) }
      return
    }

    await MainActor.run { phase = .empty }

    let configuration = URLSessionConfiguration.ephemeral
    configuration.timeoutIntervalForRequest = timeout
    configuration.timeoutIntervalForResource = timeout
    let session = URLSession(configuration: configuration)

    do {
      let (data, _) = try await session.data(from: url)
      if let uiImage = UIImage(data: data) {
        if useCache {
          ImageMemoryCache.shared.insert(uiImage, for: urlString)
        }
        await MainActor.run { phase = .success(Image(uiImage: uiImage)) }
      } else {
        await MainActor.run { phase = .failure }
      }
    } catch {
      await MainActor.run { phase = .failure }
    }
  }
}
