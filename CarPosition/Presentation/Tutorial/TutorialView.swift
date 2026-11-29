import SwiftUI

/// Tutorial animado: explica la referencia (la pisadera) y los puntos del
/// asiento con dibujos de estilo "rayos X" y colores neón
/// ([ADR 0013](../../../docs/adr/0013-tutorial-animado.md)).
///
/// Se puede pasar de escena deslizando o con los botones. Si el iPhone tiene
/// activado *Reducir movimiento*, cada escena se muestra quieta, ya completa.
struct TutorialView: View {
    @State private var step: TutorialStep
    @Environment(\.dismiss) private var dismiss

    init(start: TutorialStep = .sill) {
        _step = State(initialValue: start)
    }

    var body: some View {
        ZStack {
            TutorialBackground()
                .ignoresSafeArea()

            VStack(spacing: 12) {
                HStack {
                    Text("Cómo funciona")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.6))
                    Spacer()
                    Button("Saltar") { dismiss() }
                        .foregroundStyle(.white.opacity(0.85))
                }

                header

                TabView(selection: $step) {
                    ForEach(TutorialStep.allCases) { item in
                        TutorialScene(step: item, isActive: item == step)
                            .tag(item)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .always))

                controls
            }
            .padding()
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            (Text(step.headline.lead).foregroundColor(.white.opacity(0.65))
                + Text(step.headline.highlight).foregroundColor(step.color).bold())
                .font(.system(size: 28, weight: .semibold, design: .rounded))
                .fixedSize(horizontal: false, vertical: true)
            Text(step.caption)
                .font(.callout)
                .foregroundStyle(.white.opacity(0.78))
                .fixedSize(horizontal: false, vertical: true)
                .frame(minHeight: 66, alignment: .top)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .animation(.easeInOut(duration: 0.25), value: step)
    }

    private var controls: some View {
        HStack {
            Button("Atrás") {
                if let previous = step.previous {
                    withAnimation { step = previous }
                }
            }
            .foregroundStyle(.white.opacity(0.85))
            .opacity(step.previous == nil ? 0 : 1)
            .disabled(step.previous == nil)

            Spacer()

            Button {
                if let next = step.next {
                    withAnimation { step = next }
                } else {
                    dismiss()
                }
            } label: {
                Text(step.next == nil ? "Entendido" : "Siguiente")
                    .font(.headline)
                    .padding(.horizontal, 12)
            }
            .buttonStyle(.borderedProminent)
            .tint(step.color)
            .controlSize(.large)
        }
    }
}

/// Una escena: el dibujo animado y su etiqueta de neón.
///
/// La animación es una función del tiempo desde que la escena se muestra
/// (`TimelineView`), así se reinicia al volver a ella y se repite con una
/// pausa al final para que se vea el resultado.
struct TutorialScene: View {
    var step: TutorialStep
    var isActive: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var startDate = Date()

    var body: some View {
        TimelineView(.animation(minimumInterval: nil, paused: !isActive || reduceMotion)) { context in
            let elapsed = context.date.timeIntervalSince(startDate)
            let progress = reduceMotion ? 1 : Self.progress(elapsed: elapsed, duration: step.duration)
            let pulse = reduceMotion ? 0 : (max(0, elapsed).truncatingRemainder(dividingBy: 1.3)) / 1.3

            VStack(spacing: 18) {
                Group {
                    if step.showsDoor {
                        DoorDrawing(step: step, progress: progress, pulse: pulse)
                    } else {
                        SeatDrawing(step: step, progress: progress, pulse: pulse)
                    }
                }
                .aspectRatio(1, contentMode: .fit)
                .accessibilityHidden(true)

                NeonBadge(text: badge(progress: progress), color: badgeColor(progress: progress))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .onAppear { startDate = Date() }
        .onChange(of: isActive) { _, active in
            if active { startDate = Date() }
        }
    }

    /// Avance de 0 a 1 en `duration` segundos, una pausa en 1 y vuelta a empezar.
    static func progress(elapsed: Double, duration: Double, hold: Double = 1.5) -> Double {
        let cycle = max(0, elapsed).truncatingRemainder(dividingBy: duration + hold)
        return clamp01(cycle / duration)
    }

    private func badge(progress: Double) -> String {
        if step == .guide && progress < 0.85 {
            return "SIGUE LA GUÍA"
        }
        return step.badge
    }

    private func badgeColor(progress: Double) -> Color {
        if step == .guide && progress < 0.85 {
            return TutorialStep.cushion.color
        }
        return step.color
    }
}
