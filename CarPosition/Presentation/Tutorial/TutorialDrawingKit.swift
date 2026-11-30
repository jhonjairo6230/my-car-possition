import SwiftUI

// Piezas de dibujo del tutorial: todo se describe en coordenadas de 0 a 1
// dentro de un dibujo cuadrado y se escala al tamaño real. El estilo imita
// "rayos X": siluetas de vidrio translúcido y lo importante en neón.

extension CGPoint {
    /// De coordenadas 0…1 a puntos dentro de `rect`.
    func scaled(to rect: CGRect) -> CGPoint {
        CGPoint(x: rect.minX + x * rect.width, y: rect.minY + y * rect.height)
    }

    static func lerp(_ a: CGPoint, _ b: CGPoint, _ t: Double) -> CGPoint {
        CGPoint(x: a.x + (b.x - a.x) * t, y: a.y + (b.y - a.y) * t)
    }

    /// Gira el punto alrededor de `center` (y hacia abajo, como en pantalla).
    func rotated(around center: CGPoint, degrees: Double) -> CGPoint {
        let radians = degrees * .pi / 180
        let dx = x - center.x
        let dy = y - center.y
        return CGPoint(
            x: center.x + dx * cos(radians) - dy * sin(radians),
            y: center.y + dx * sin(radians) + dy * cos(radians)
        )
    }
}

/// Limita un valor a 0…1.
func clamp01(_ value: Double) -> Double {
    min(1, max(0, value))
}

/// Progreso de un tramo de la animación: 0 antes de `start`, 1 después de
/// `end` y proporcional entre medias.
func segment(_ progress: Double, from start: Double, to end: Double) -> Double {
    clamp01((progress - start) / (end - start))
}

/// Una línea quebrada por varios puntos (coordenadas 0…1).
struct PolylineShape: Shape {
    var points: [CGPoint]

    func path(in rect: CGRect) -> Path {
        var path = Path()
        guard let first = points.first else { return path }
        path.move(to: first.scaled(to: rect))
        for point in points.dropFirst() {
            path.addLine(to: point.scaled(to: rect))
        }
        return path
    }
}

/// Una barra gruesa con los bordes redondeados: el contorno de una línea
/// trazada con grosor. Sirve para las piezas "de vidrio" (pilares, asiento).
struct GhostBarShape: Shape {
    var points: [CGPoint]
    var width: CGFloat

    func path(in rect: CGRect) -> Path {
        PolylineShape(points: points)
            .path(in: rect)
            .strokedPath(StrokeStyle(lineWidth: width, lineCap: .round, lineJoin: .round))
    }
}

/// Pieza de vidrio translúcido con un borde fino y luminoso.
struct GhostBar: View {
    var points: [CGPoint]
    var width: CGFloat
    var opacity: Double = 1

    var body: some View {
        ZStack {
            GhostBarShape(points: points, width: width)
                .fill(Color.white.opacity(0.07 * opacity))
            GhostBarShape(points: points, width: width)
                .stroke(Color.white.opacity(0.38 * opacity), lineWidth: 1.5)
        }
    }
}

/// Línea de neón que se va dibujando según `progress`.
struct NeonLine: View {
    var points: [CGPoint]
    var color: Color
    var width: CGFloat
    var progress: Double = 1

    var body: some View {
        PolylineShape(points: points)
            .trim(from: 0, to: progress)
            .stroke(color, style: StrokeStyle(lineWidth: width, lineCap: .round, lineJoin: .round))
            .shadow(color: color.opacity(0.9), radius: 4)
            .shadow(color: color.opacity(0.6), radius: 12)
    }
}

/// Puntos de un arco entre dos direcciones, alrededor de `center`.
func arcPoints(center: CGPoint, from: CGVector, to: CGVector, radius: Double, steps: Int = 24) -> [CGPoint] {
    func normalized(_ v: CGVector) -> CGVector {
        let length = (v.dx * v.dx + v.dy * v.dy).squareRoot()
        return length > 0 ? CGVector(dx: v.dx / length, dy: v.dy / length) : CGVector(dx: 0, dy: -1)
    }
    let a = normalized(from)
    let b = normalized(to)
    return (0...steps).map { step in
        let t = Double(step) / Double(steps)
        let direction = normalized(CGVector(dx: a.dx * (1 - t) + b.dx * t, dy: a.dy * (1 - t) + b.dy * t))
        return CGPoint(x: center.x + direction.dx * radius, y: center.y + direction.dy * radius)
    }
}

/// Punto marcado: un círculo de neón con su número y una onda que late.
struct NeonPoint: View {
    var number: Int?
    var color: Color
    /// Fase del latido, de 0 a 1.
    var pulse: Double

    var body: some View {
        ZStack {
            Circle()
                .stroke(color.opacity(0.7 * (1 - pulse)), lineWidth: 2)
                .frame(width: 22 + 26 * pulse, height: 22 + 26 * pulse)
            Circle()
                .fill(color)
                .frame(width: 22, height: 22)
                .shadow(color: color, radius: 8)
            if let number {
                Text("\(number)")
                    .font(.caption.weight(.heavy))
                    .foregroundStyle(.black)
            }
        }
    }
}

/// La mira de la cámara, como en la pantalla de realidad aumentada.
struct TutorialReticle: View {
    var body: some View {
        ZStack {
            Circle().stroke(lineWidth: 2).frame(width: 34, height: 34)
            Rectangle().frame(width: 2, height: 12)
            Rectangle().frame(width: 12, height: 2)
        }
        .foregroundStyle(.white)
        .shadow(color: .black.opacity(0.8), radius: 3)
    }
}

/// Etiqueta grande de neón bajo el dibujo.
struct NeonBadge: View {
    var text: String
    var color: Color

    var body: some View {
        Text(text)
            .font(.system(size: 24, weight: .heavy, design: .rounded))
            .tracking(2)
            .lineLimit(1)
            .minimumScaleFactor(0.6)
            .foregroundStyle(color)
            .padding(.horizontal, 22)
            .padding(.vertical, 12)
            .background(RoundedRectangle(cornerRadius: 14).fill(Color.black.opacity(0.65)))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(color.opacity(0.85), lineWidth: 2))
            .shadow(color: color.opacity(0.45), radius: 12)
    }
}

/// Texto pequeño junto a una pieza del dibujo (por ejemplo, "PILAR A").
struct DiagramLabel: View {
    var text: String
    var color: Color = .white
    var isHighlighted = false

    var body: some View {
        Text(text)
            .font(.caption.weight(.heavy))
            .tracking(1)
            .foregroundStyle(isHighlighted ? color : Color.white.opacity(0.55))
            .shadow(color: isHighlighted ? color.opacity(0.8) : .clear, radius: 6)
    }
}

/// Fondo oscuro con una luz cálida en una esquina.
struct TutorialBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.03, green: 0.04, blue: 0.06), Color(red: 0.06, green: 0.08, blue: 0.11)],
                startPoint: .top,
                endPoint: .bottom
            )
            RadialGradient(
                colors: [Color(red: 1.0, green: 0.7, blue: 0.35).opacity(0.22), .clear],
                center: .topTrailing,
                startRadius: 10,
                endRadius: 460
            )
        }
    }
}
