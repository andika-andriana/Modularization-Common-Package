import SwiftUI

public enum AppRoute: Hashable {
  case tabs
  case detail(Int)
}

@available(iOS 16.0, *)
@MainActor
public final class AppRouter: ObservableObject {
  @Published public var path = NavigationPath()

  public init() {}

  public func toDetail(id: Int) {
    path.append(AppRoute.detail(id))
  }

  public func backToTabs() {
    path = NavigationPath()
  }
}
