import Foundation

public struct Profile: Equatable {
  public var name: String
  public var job: String
  public var email: String
  public var interests: String

  public init(name: String, job: String, email: String, interests: String) {
    self.name = name
    self.job = job
    self.email = email
    self.interests = interests
  }
}

public final class ProfileManager {
  public static let shared = ProfileManager()

  private let storage: UserDefaults

  private enum Key {
    static let name = "profile_name"
    static let job = "profile_job"
    static let email = "profile_email"
    static let interests = "profile_interests"
  }

  public init(storage: UserDefaults = .standard) {
    self.storage = storage
  }

  public func load() -> Profile {
    Profile(
      name: storage.string(forKey: Key.name) ?? "",
      job: storage.string(forKey: Key.job) ?? "",
      email: storage.string(forKey: Key.email) ?? "",
      interests: storage.string(forKey: Key.interests) ?? ""
    )
  }

  public func save(_ profile: Profile) {
    storage.set(profile.name, forKey: Key.name)
    storage.set(profile.job, forKey: Key.job)
    storage.set(profile.email, forKey: Key.email)
    storage.set(profile.interests, forKey: Key.interests)
  }

  public func registerDefaults(
    name: String = "Andika Andriana",
    job: String = "Mobile Developer",
    email: String = "andika@example.com",
    interests: String = "iOS, Flutter, Design Systems"
  ) {
    let defaults: [String: Any] = [
      Key.name: name,
      Key.job: job,
      Key.email: email,
      Key.interests: interests
    ]
    storage.register(defaults: defaults)
  }
}
