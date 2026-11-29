import Foundation

/// Recuerda si el tutorial ya se mostró, para abrirlo solo la primera vez que
/// se crea una posición.
///
/// Es una preferencia de la interfaz, no un dato del dominio: vive en
/// `UserDefaults`, como `CanvasPreferences` en DrawPad.
@MainActor
final class TutorialPreferences {
    private let defaults: UserDefaults
    private let key = "tutorialSeen"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var hasSeenTutorial: Bool {
        get { defaults.bool(forKey: key) }
        set { defaults.set(newValue, forKey: key) }
    }

    /// `true` la primera vez que se pregunta; después, `false`.
    func consumeFirstTime() -> Bool {
        guard !hasSeenTutorial else { return false }
        hasSeenTutorial = true
        return true
    }
}
