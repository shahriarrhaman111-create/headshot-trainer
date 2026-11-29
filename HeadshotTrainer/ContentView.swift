import SwiftUI

struct ContentView: View {
    @State private var hits = 0
    @State private var attempts = 0
    @State private var target = CGPoint(x: 0.5, y: 0.35)
    @State private var sensitivity = 65.0
    @State private var fireButton = 55.0

    private var accuracy: Int { attempts == 0 ? 0 : Int((Double(hits) / Double(attempts) * 100).rounded()) }

    var body: some View {
        ZStack {
            Color(red: 0.055, green: 0.075, blue: 0.11).ignoresSafeArea()
            ScrollView {
                VStack(spacing: 18) {
                    VStack(spacing: 6) {
                        Text("HEADSHOT TRAINER").font(.system(size: 25, weight: .black, design: .rounded)).foregroundStyle(.white)
                        Text("Aim practice • Not connected to Free Fire").font(.caption).foregroundStyle(.white.opacity(0.65))
                    }.padding(.top, 24)

                    HStack(spacing: 10) {
                        stat("HITS", value: hits)
                        stat("ATTEMPTS", value: attempts)
                        stat("ACCURACY", value: accuracy, suffix: "%")
                    }

                    GeometryReader { geo in
                        ZStack {
                            RoundedRectangle(cornerRadius: 22).fill(Color(red: 0.10, green: 0.14, blue: 0.20))
                            Path { p in
                                for x in stride(from: 0.0, through: 1.0, by: 0.1) {
                                    p.move(to: CGPoint(x: geo.size.width * x, y: 0)); p.addLine(to: CGPoint(x: geo.size.width * x, y: geo.size.height))
                                }
                                for y in stride(from: 0.0, through: 1.0, by: 0.1) {
                                    p.move(to: CGPoint(x: 0, y: geo.size.height * y)); p.addLine(to: CGPoint(x: geo.size.width, y: geo.size.height * y))
                                }
                            }.stroke(.white.opacity(0.07), lineWidth: 1)
                            Circle().stroke(.red.opacity(0.8), lineWidth: 2).frame(width: 54, height: 54).position(x: target.x * geo.size.width, y: target.y * geo.size.height)
                            Circle().fill(.red).frame(width: 12, height: 12).position(x: target.x * geo.size.width, y: target.y * geo.size.height)
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 22))
                        .contentShape(Rectangle())
                        .onTapGesture { location in
                            attempts += 1
                            let dx = location.x - target.x * geo.size.width
                            let dy = location.y - target.y * geo.size.height
                            if hypot(dx, dy) < 30 { hits += 1 }
                            withAnimation(.easeInOut(duration: 0.18)) {
                                target = CGPoint(x: CGFloat.random(in: 0.12...0.88), y: CGFloat.random(in: 0.12...0.88))
                            }
                        }
                    }
                    .frame(height: 310)

                    Text("Tap the red target as quickly and accurately as you can.").font(.subheadline).foregroundStyle(.white.opacity(0.75))

                    VStack(spacing: 14) {
                        setting("Sensitivity reference", value: $sensitivity)
                        setting("Fire button size reference", value: $fireButton)
                    }
                    .padding(18).background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 18))

                    Button("RESET SESSION") { hits = 0; attempts = 0 }
                        .font(.system(size: 15, weight: .bold)).foregroundStyle(.white)
                        .padding(.vertical, 14).frame(maxWidth: .infinity)
                        .background(Color.orange, in: RoundedRectangle(cornerRadius: 14))
                }.padding(.horizontal, 18).padding(.bottom, 28)
            }
        }
        .preferredColorScheme(.dark)
    }

    private func stat(_ label: String, value: Int, suffix: String = "") -> some View {
        VStack(spacing: 5) {
            Text("\(value)\(suffix)").font(.system(size: 22, weight: .bold, design: .rounded)).foregroundStyle(.white)
            Text(label).font(.system(size: 10, weight: .bold)).foregroundStyle(.white.opacity(0.55))
        }.frame(maxWidth: .infinity).padding(.vertical, 13).background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 14))
    }

    private func setting(_ title: String, value: Binding<Double>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack { Text(title).foregroundStyle(.white); Spacer(); Text("\(Int(value.wrappedValue))").foregroundStyle(.orange).monospacedDigit() }
            Slider(value: value, in: 1...100).tint(.orange)
        }
    }
}
