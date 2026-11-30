import Foundation

/// Textos de cada punto que se marca con la cámara trasera.
///
/// En la interfaz se usan palabras de todos los días:
///
/// - El "umbral" del código (`sillRear`, `sillFront`) es la **pisadera**: la
///   parte de abajo del marco de la puerta.
/// - El "cojín" del código (`cushionFront`) es la **base del asiento**: donde
///   uno se sienta. "Cojín" se confundía con una almohada.
extension SeatLandmark {
    var title: String {
        switch self {
        case .sillRear: return "Pisadera, extremo trasero"
        case .sillFront: return "Pisadera, extremo delantero"
        case .cushionFront: return "Borde delantero de la base del asiento"
        case .backrestLower: return "Respaldo, parte baja"
        case .backrestUpper: return "Respaldo, parte alta"
        }
    }

    var instruction: String {
        switch self {
        case .sillRear:
            return "Abre la puerta del conductor. Apunta a la pisadera (la parte de abajo del marco de la puerta), en el extremo junto al pilar B: el poste entre tu puerta y la de atrás."
        case .sillFront:
            return "Ahora al otro extremo de la pisadera, junto al pilar A: el lado de las bisagras de la puerta, hacia el parabrisas."
        case .cushionFront:
            return "Apunta a la orilla de la base del asiento (donde te sientas) que queda bajo tus rodillas, en el centro."
        case .backrestLower:
            return "Apunta al centro del respaldo, un palmo por encima de la base del asiento."
        case .backrestUpper:
            return "Apunta al centro del respaldo, justo debajo del reposacabezas."
        }
    }
}
