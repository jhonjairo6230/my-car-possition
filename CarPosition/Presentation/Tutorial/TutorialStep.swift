import SwiftUI

/// Las escenas del tutorial animado, en orden.
///
/// Las tres primeras explican la **referencia del auto** (la pisadera y sus
/// dos extremos); las tres últimas, el **asiento** y cómo guía la app. Cada
/// escena tiene su color neón, el mismo que luego usa la realidad aumentada
/// para esa parte.
enum TutorialStep: Int, CaseIterable, Identifiable, Hashable {
    case sill
    case sillRear
    case sillFront
    case cushion
    case backrest
    case guide

    var id: Int { rawValue }

    /// Escena con la que empieza la parte del asiento.
    static let firstSeatStep: TutorialStep = .cushion

    var next: TutorialStep? { TutorialStep(rawValue: rawValue + 1) }
    var previous: TutorialStep? { TutorialStep(rawValue: rawValue - 1) }

    /// `true` si la escena dibuja la puerta (si no, el asiento).
    var showsDoor: Bool {
        self == .sill || self == .sillRear || self == .sillFront
    }

    /// Color neón de la escena.
    var color: Color {
        switch self {
        case .sill, .sillRear, .sillFront: return Color(red: 0.31, green: 0.78, blue: 1.0)
        case .cushion: return Color(red: 1.0, green: 0.62, blue: 0.2)
        case .backrest: return Color(red: 1.0, green: 0.38, blue: 0.62)
        case .guide: return Color(red: 0.3, green: 0.9, blue: 0.5)
        }
    }

    /// Titular: un comienzo tenue y la palabra clave en el color de la escena.
    var headline: (lead: String, highlight: String) {
        switch self {
        case .sill: return ("Primero, la ", "pisadera")
        case .sillRear: return ("Punto 1: junto al ", "pilar B")
        case .sillFront: return ("Punto 2: junto al ", "pilar A")
        case .cushion: return ("Ahora, la ", "base del asiento")
        case .backrest: return ("Y el ", "ángulo del respaldo")
        case .guide: return ("La guía te lleva ", "a tu sitio")
        }
    }

    var caption: String {
        switch self {
        case .sill:
            return "La parte de abajo del marco de la puerta del conductor. No se mueve nunca: es la regla con la que la app mide tu asiento."
        case .sillRear:
            return "El extremo de la pisadera junto al poste entre tu puerta y la de atrás. Apunta la mira y pulsa Marcar."
        case .sillFront:
            return "El otro extremo, del lado de las bisagras. Con los dos puntos, la app sabe dónde está tu auto."
        case .cushion:
            return "Punto 3: la orilla donde te sientas que queda bajo tus rodillas, en el centro. Dice si el asiento está adelante, atrás, arriba o abajo."
        case .backrest:
            return "Puntos 4 y 5: abajo y arriba del respaldo, en el centro. La línea entre ellos da su inclinación."
        case .guide:
            return "Al ajustar, mueve la palanca hasta que lo naranja toque lo verde. Cuando coincide, todo se pone verde."
        }
    }

    /// Etiqueta grande bajo el dibujo.
    var badge: String {
        switch self {
        case .sill: return "PISADERA"
        case .sillRear: return "PUNTO 1 · PILAR B"
        case .sillFront: return "PUNTO 2 · PILAR A"
        case .cushion: return "PUNTO 3 · BASE"
        case .backrest: return "PUNTOS 4 Y 5"
        case .guide: return "EN SU SITIO"
        }
    }

    /// Segundos que dura la animación de la escena (luego se repite).
    var duration: Double {
        switch self {
        case .sill: return 1.8
        case .sillRear, .sillFront, .cushion: return 2.4
        case .backrest: return 3.2
        case .guide: return 3.0
        }
    }
}
