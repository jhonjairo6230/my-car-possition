import SwiftUI

/// Explica dónde apuntar en el asiento (los puntos 3, 4 y 5) y qué dibuja la
/// guía, con un dibujo del asiento visto de lado.
///
/// Se abre con el botón "¿Dónde apunto?" de las pantallas de realidad
/// aumentada mientras se marca o se ajusta el asiento.
struct SeatHelpView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    SeatDiagram()
                        .frame(height: 240)
                        .accessibilityLabel("Dibujo del asiento de lado con tres puntos: la orilla delantera de la base, el respaldo abajo y el respaldo arriba")

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Dónde apuntar").font(.headline)
                        Label("**Orilla delantera de la base:** la parte donde te sientas, en la orilla que queda bajo tus rodillas, en el centro. Con este punto se sabe si el asiento está más adelante o atrás, y más alto o bajo.", systemImage: "3.circle.fill")
                        Label("**Respaldo, abajo:** en el centro del respaldo, un palmo por encima de la base.", systemImage: "4.circle.fill")
                        Label("**Respaldo, arriba:** en el centro, justo debajo del reposacabezas. Con la línea entre los dos puntos del respaldo sale su ángulo.", systemImage: "5.circle.fill")
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Qué dibuja la guía").font(.headline)
                        Label("**Bola verde:** dónde debe quedar la orilla de la base del asiento. La **bola naranja** es dónde está ahora: mueve el asiento con la palanca hasta que se toquen.", systemImage: "circle.fill")
                        Label("**Barra verde:** el ángulo ideal del respaldo. La **barra naranja** es el de ahora, con un arco entre las dos: inclina o endereza el respaldo hasta que coincidan.", systemImage: "line.diagonal")
                        Text("Cuando coincide, lo naranja se pone verde y sale «en su sitio».")
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Para que mida bien").font(.headline)
                        Text("• Apunta siempre a los mismos sitios (por ejemplo, una costura de la tapicería).")
                        Text("• Mueve el móvil despacio hasta que la mira se ponga verde y pulsa Marcar.")
                        Text("• Al ajustar, mantén la mira sobre el asiento mientras mueves la palanca.")
                    }
                }
                .padding()
            }
            .navigationTitle("¿Dónde apunto?")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Entendido") { dismiss() }
                }
            }
        }
    }
}

/// El asiento del conductor visto de lado (el frente del auto a la
/// izquierda), con los tres puntos numerados.
private struct SeatDiagram: View {
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            // Base del asiento: de la orilla delantera (izquierda) al respaldo.
            let baseFront = CGPoint(x: width * 0.18, y: height * 0.70)
            let baseBack = CGPoint(x: width * 0.62, y: height * 0.74)
            // Respaldo, inclinado hacia atrás.
            let backTop = CGPoint(x: width * 0.78, y: height * 0.14)
            let backLower = interpolate(baseBack, backTop, 0.22)
            let backUpper = interpolate(baseBack, backTop, 0.86)

            ZStack {
                // Base del asiento.
                Path { path in
                    path.move(to: baseFront)
                    path.addLine(to: baseBack)
                }
                .stroke(Color.secondary, style: StrokeStyle(lineWidth: 26, lineCap: .round))

                // Respaldo.
                Path { path in
                    path.move(to: baseBack)
                    path.addLine(to: backTop)
                }
                .stroke(Color.secondary, style: StrokeStyle(lineWidth: 26, lineCap: .round))

                // Reposacabezas.
                Capsule()
                    .fill(Color.secondary)
                    .frame(width: 30, height: 44)
                    .rotationEffect(.degrees(16))
                    .position(x: backTop.x + 10, y: backTop.y - 30)

                // Pata y riel.
                Path { path in
                    path.move(to: CGPoint(x: width * 0.40, y: height * 0.76))
                    path.addLine(to: CGPoint(x: width * 0.40, y: height * 0.90))
                    path.move(to: CGPoint(x: width * 0.22, y: height * 0.92))
                    path.addLine(to: CGPoint(x: width * 0.62, y: height * 0.92))
                }
                .stroke(Color.secondary.opacity(0.6), style: StrokeStyle(lineWidth: 6, lineCap: .round))

                point(3, at: baseFront)
                point(4, at: backLower)
                point(5, at: backUpper)

                Text("Base del asiento")
                    .font(.caption.bold())
                    .position(x: width * 0.38, y: height * 0.60)
                Text("Respaldo")
                    .font(.caption.bold())
                    .position(x: width * 0.88, y: height * 0.50)
                Text("◀ frente del auto")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .position(x: width * 0.14, y: height - 6)
            }
        }
    }

    private func interpolate(_ a: CGPoint, _ b: CGPoint, _ t: CGFloat) -> CGPoint {
        CGPoint(x: a.x + (b.x - a.x) * t, y: a.y + (b.y - a.y) * t)
    }

    private func point(_ number: Int, at position: CGPoint) -> some View {
        Text("\(number)")
            .font(.caption.bold())
            .foregroundStyle(.white)
            .frame(width: 26, height: 26)
            .background(Circle().fill(Color.orange))
            .position(position)
    }
}
