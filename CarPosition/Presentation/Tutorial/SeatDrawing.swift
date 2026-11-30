import SwiftUI

/// El asiento del conductor visto de lado (el frente del auto a la
/// izquierda), en estilo "rayos X". Según la escena se enciende la orilla de
/// la base, se marcan los puntos del respaldo con su ángulo, o se muestra
/// cómo la guía lleva el asiento hasta la posición ideal.
struct SeatDrawing: View {
    var step: TutorialStep
    /// Avance de la animación de la escena, de 0 a 1.
    var progress: Double
    /// Fase del latido de los puntos, de 0 a 1.
    var pulse: Double

    // Asiento ideal, en coordenadas 0…1.
    private let idealFront = CGPoint(x: 0.20, y: 0.62)
    private let idealBack = CGPoint(x: 0.60, y: 0.66)
    private let idealTop = CGPoint(x: 0.75, y: 0.17)

    private static let orange = TutorialStep.cushion.color
    private static let green = TutorialStep.guide.color

    var body: some View {
        GeometryReader { geometry in
            let rect = CGRect(origin: .zero, size: geometry.size)
            let seat = currentSeat
            let lower = CGPoint.lerp(seat.back, seat.top, 0.22)
            let upper = CGPoint.lerp(seat.back, seat.top, 0.86)

            ZStack {
                seatGhost(seat)
                DiagramLabel(text: "◀ FRENTE")
                    .position(CGPoint(x: 0.14, y: 0.95).scaled(to: rect))

                switch step {
                case .cushion:
                    NeonLine(points: [seat.front, CGPoint.lerp(seat.front, seat.back, 0.35)], color: step.color, width: 12, progress: segment(progress, from: 0, to: 0.5))
                    DiagramLabel(text: "BASE DEL ASIENTO", color: step.color, isHighlighted: true)
                        .position(CGPoint(x: 0.40, y: 0.53).scaled(to: rect))
                    NeonPoint(number: 3, color: step.color, pulse: pulse)
                        .position(seat.front.scaled(to: rect))
                        .opacity(segment(progress, from: 0.7, to: 0.85))
                    TutorialReticle()
                        .position(CGPoint.lerp(CGPoint(x: 0.45, y: 0.30), seat.front, segment(progress, from: 0, to: 0.7)).scaled(to: rect))

                case .backrest:
                    backrestAngle(lower: lower, upper: upper, rect: rect)

                case .guide:
                    guide(seat: seat, lower: lower, upper: upper, rect: rect)

                case .sill, .sillRear, .sillFront:
                    EmptyView()
                }
            }
        }
    }

    // MARK: - Partes

    private struct Seat {
        var front: CGPoint
        var back: CGPoint
        var top: CGPoint
    }

    /// En la escena de la guía, el asiento empieza más atrás y más inclinado
    /// y llega al ideal; en las demás, está quieto en el ideal.
    private var currentSeat: Seat {
        guard step == .guide else {
            return Seat(front: idealFront, back: idealBack, top: idealTop)
        }
        let remaining = 1 - segment(progress, from: 0.15, to: 0.85)
        let shift = 0.12 * remaining
        let back = CGPoint(x: idealBack.x + shift, y: idealBack.y)
        let top = CGPoint(x: idealTop.x + shift, y: idealTop.y).rotated(around: back, degrees: 12 * remaining)
        return Seat(front: CGPoint(x: idealFront.x + shift, y: idealFront.y), back: back, top: top)
    }

    /// El asiento de vidrio: base, respaldo, reposacabezas, pata y riel.
    private func seatGhost(_ seat: Seat) -> some View {
        let direction = CGVector(dx: seat.top.x - seat.back.x, dy: seat.top.y - seat.back.y)
        let headrestStart = CGPoint(x: seat.top.x + direction.dx * 0.06, y: seat.top.y + direction.dy * 0.06)
        let headrestEnd = CGPoint(x: seat.top.x + direction.dx * 0.2, y: seat.top.y + direction.dy * 0.2)
        let leg = CGPoint.lerp(seat.front, seat.back, 0.55)
        return ZStack {
            GhostBar(points: [seat.front, seat.back], width: 30)
            GhostBar(points: [seat.back, seat.top], width: 30)
            GhostBar(points: [headrestStart, headrestEnd], width: 24)
            GhostBar(points: [CGPoint(x: leg.x, y: leg.y + 0.03), CGPoint(x: leg.x, y: 0.82)], width: 8)
            GhostBar(points: [CGPoint(x: 0.14, y: 0.84), CGPoint(x: 0.80, y: 0.84)], width: 6, opacity: 0.6)
        }
    }

    /// Puntos 4 y 5, la barra entre ellos, la vertical y el arco del ángulo.
    @ViewBuilder
    private func backrestAngle(lower: CGPoint, upper: CGPoint, rect: CGRect) -> some View {
        let color = step.color
        let length = Double(hypot(upper.x - lower.x, upper.y - lower.y))
        let vertical = CGPoint(x: lower.x, y: lower.y - length)
        let degrees = atan2(Double(upper.x - lower.x), Double(lower.y - upper.y)) * 180 / .pi

        PolylineShape(points: [lower, vertical])
            .stroke(Color.white.opacity(0.5), style: StrokeStyle(lineWidth: 2, dash: [6, 6]))
            .opacity(segment(progress, from: 0.55, to: 0.7))
        NeonLine(points: [lower, upper], color: color, width: 6, progress: segment(progress, from: 0.35, to: 0.6))
        NeonLine(
            points: arcPoints(
                center: lower,
                from: CGVector(dx: 0, dy: -1),
                to: CGVector(dx: upper.x - lower.x, dy: upper.y - lower.y),
                radius: 0.16
            ),
            color: color,
            width: 4,
            progress: segment(progress, from: 0.7, to: 0.95)
        )
        Text("\(Int(degrees.rounded()))°")
            .font(.headline.weight(.heavy))
            .foregroundStyle(color)
            .shadow(color: color, radius: 6)
            .position(CGPoint(x: lower.x + 0.06, y: lower.y - 0.22).scaled(to: rect))
            .opacity(segment(progress, from: 0.9, to: 1))
        NeonPoint(number: 4, color: color, pulse: pulse)
            .position(lower.scaled(to: rect))
            .opacity(segment(progress, from: 0.05, to: 0.2))
        NeonPoint(number: 5, color: color, pulse: pulse)
            .position(upper.scaled(to: rect))
            .opacity(segment(progress, from: 0.25, to: 0.4))
        DiagramLabel(text: "RESPALDO", color: color, isHighlighted: true)
            .position(CGPoint(x: 0.88, y: 0.48).scaled(to: rect))
    }

    /// La guía: el ideal en verde translúcido y lo actual en naranja, que
    /// llega al ideal y se vuelve verde.
    @ViewBuilder
    private func guide(seat: Seat, lower: CGPoint, upper: CGPoint, rect: CGRect) -> some View {
        let reached = progress >= 0.85
        let current = reached ? Self.green : Self.orange
        let idealLower = CGPoint.lerp(idealBack, idealTop, 0.22)
        let idealUpper = CGPoint.lerp(idealBack, idealTop, 0.86)

        // El fantasma del ideal.
        NeonLine(points: [idealLower, idealUpper], color: Self.green.opacity(0.45), width: 8)
        Circle()
            .fill(Self.green.opacity(0.35))
            .overlay(Circle().stroke(Self.green, lineWidth: 2))
            .frame(width: 34, height: 34)
            .shadow(color: Self.green, radius: 8)
            .position(idealFront.scaled(to: rect))

        // Lo de ahora, que se acerca.
        NeonLine(points: [lower, upper], color: current, width: 6)
        if !reached {
            NeonLine(points: [seat.front, idealFront], color: current.opacity(0.7), width: 3)
        }
        NeonPoint(number: nil, color: current, pulse: reached ? pulse : 0)
            .position(seat.front.scaled(to: rect))
    }
}
