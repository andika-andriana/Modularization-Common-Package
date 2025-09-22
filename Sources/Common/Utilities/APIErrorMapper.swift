import Foundation

public enum APIErrorMapper {
  public static func message(for error: Error) -> String {
    (error as NSError).localizedDescription
  }
}
