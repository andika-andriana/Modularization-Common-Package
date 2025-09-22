import Foundation
import SwiftUI

#if !SWIFT_PACKAGE
private final class CommonBundleFinder {}
#endif

public enum CommonLocalization {
#if SWIFT_PACKAGE
  private static let bundle: Bundle = .module
#else
  private static let bundle: Bundle = {
    Bundle(for: CommonBundleFinder.self)
  }()
#endif

  public static func string(_ key: String, comment: String = "") -> String {
    NSLocalizedString(key, tableName: nil, bundle: bundle, value: key, comment: comment)
  }

  public static func localizedKey(_ key: String) -> LocalizedStringKey {
    LocalizedStringKey(key)
  }

  public static func text(_ key: String) -> Text {
    Text(LocalizedStringKey(key), bundle: bundle)
  }

  public static var resourceBundle: Bundle { bundle }
}
