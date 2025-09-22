import SwiftUI

public struct ErrorStateView: View {
  private let message: String
  private let retryKey: String
  private let onRetry: () -> Void

  public init(
    message: String,
    retryKey: String,
    onRetry: @escaping () -> Void
  ) {
    self.message = message
    self.retryKey = retryKey
    self.onRetry = onRetry
  }

  public var body: some View {
    VStack(spacing: 12) {
      Image(systemName: "exclamationmark.triangle")
        .font(.system(size: 36))
      Text(message)
        .multilineTextAlignment(.center)
        .foregroundColor(.red)
      Button(action: onRetry) {
        CommonLocalization.text(retryKey)
          .fontWeight(.semibold)
          .padding(.horizontal, 16)
          .padding(.vertical, 8)
      }
      .buttonStyle(.borderedProminent)
    }
    .padding()
  }
}
