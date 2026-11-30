import SwiftUI

/// La puerta del conductor abierta, vista desde fuera, en estilo "rayos X":
/// los pilares y el techo de vidrio, el asiento apenas visible y la pisadera
/// abajo. Según la escena se enciende la pisadera, el pilar B o el pilar A,
/// y la mira recorre los dos puntos que se marcan.
struct DoorDrawing: View {
    var step: TutorialStep
    /// Avance de la animación de la escena, de 0 a 1.
    var progress: Double
    /// Fase del latido de los puntos, de 0 a 1.
    var pulse: Double

    // Coordenadas 0…1: el frente del auto a la izquierda.
    private let sillFront = CGPoint(x: 0.12, y: 0.80)
    private let sillRear = CGPoint(x: 0.88, y: 0.80)
    private let roofFront = CGPoint(x: 0.27, y: 0.16)
    private let roofRear = CGPoint(x: 0.88, y: 0.16)

    var body: some View {
        GeometryReader { geometry in
            let rect = CGRect(origin: .zero, size: geometry.size)
            let color = step.color

            ZStack {
                // El auto en vidrio: pilar A, techo, pilar B y el asiento al fondo.
                GhostBar(points: [sillFront, roofFront], width: 16)
                GhostBar(points: [roofFront, roofRear], width: 12)
                GhostBar(points: [roofRear, sillRear], width: 16)
                GhostBar(points: [CGPoint(x: 0.38, y: 0.60), CGPoint(x: 0.64, y: 0.62)], width: 22, opacity: 0.45)
                GhostBar(points: [CGPoint(x: 0.64, y: 0.62), CGPoint(x: 0.72, y: 0.30)], width: 22, opacity: 0.45)
                GhostBar(points: [sillFront, sillRear], width: 14)

                DiagramLabel(text: "PILAR A", color: color, isHighlighted: step == .sillFront)
                    .position(CGPoint(x: 0.25, y: 0.07).scaled(to: rect))
                DiagramLabel(text: "PILAR B", color: color, isHighlighted: step == .sillRear)
                    .position(CGPoint(x: 0.86, y: 0.07).scaled(to: rect))
                DiagramLabel(text: "◀ FRENTE", color: color)
                    .position(CGPoint(x: 0.14, y: 0.93).scaled(to: rect))

                switch step {
                case .sill:
                    NeonLine(points: [sillFront, sillRear], color: color, width: 10, progress: progress)
                    DiagramLabel(text: "PISADERA", color: color, isHighlighted: true)
                        .position(CGPoint(x: 0.5, y: 0.88).scaled(to: rect))
                        .opacity(segment(progress, from: 0.6, to: 1))

                case .sillRear:
                    NeonLine(points: [roofRear, sillRear], color: color, width: 6)
                        .opacity(segment(progress, from: 0, to: 0.5))
                    NeonPoint(number: 1, color: color, pulse: pulse)
                        .position(sillRear.scaled(to: rect))
                        .opacity(segment(progress, from: 0.7, to: 0.85))
                    TutorialReticle()
                        .position(CGPoint.lerp(CGPoint(x: 0.5, y: 0.42), sillRear, segment(progress, from: 0, to: 0.7)).scaled(to: rect))

                case .sillFront:
                    let travel = segment(progress, from: 0.1, to: 0.8)
                    NeonLine(points: [sillFront, roofFront], color: color, width: 6)
                        .opacity(segment(progress, from: 0, to: 0.5))
                    NeonLine(points: [sillRear, sillFront], color: color, width: 6, progress: travel)
                    NeonPoint(number: 1, color: color, pulse: 0)
                        .position(sillRear.scaled(to: rect))
                    NeonPoint(number: 2, color: color, pulse: pulse)
                        .position(sillFront.scaled(to: rect))
                        .opacity(segment(progress, from: 0.8, to: 0.92))
                    TutorialReticle()
                        .position(CGPoint.lerp(sillRear, sillFront, travel).scaled(to: rect))

                case .cushion, .backrest, .guide:
                    EmptyView()
                }
            }
        }
    }
}
