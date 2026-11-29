import SwiftUI

@main
struct HeadshotTrainerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @State private var sensitivity = 85.0
    @State private var fireButtonSize = 48.0
    @State private var session = false
    @State private var hits = 0
    @State private var attempts = 0
    @State private var target = CGPoint(x: 0.5, y: 0.45)

    var accuracy: Int {
        guard attempts > 0 else { return 0 }
        return Int((Double(hits) / Double(attempts) * 100).rounded())
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    header

                    HStack(spacing: 12) {
                        statCard(title: "HITS", value: "\(hits)")
                        statCard(title: "ATTEMPTS", value: "\(attempts)")
                        statCard(title: "ACCURACY", value: "\(accuracy)%")
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("AIM PRACTICE")
                            .font(.headline)
                        Text("Tap the target as it moves. This is a standalone trainer; it does not connect to or modify Free Fire.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        GeometryReader { proxy in
                            ZStack {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color(red: 0.08, green: 0.10, blue: 0.14))
                                Circle()
                                    .stroke(.white.opacity(0.10), lineWidth: 1)
                                    .frame(width: 190, height: 190)
                                Circle()
                                    .stroke(.white.opacity(0.10), lineWidth: 1)
                                    .frame(width: 120, height: 120)
                                Circle()
                                    .fill(Color.red)
                                    .frame(width: 34, height: 34)
                                    .overlay(Circle().stroke(.white, lineWidth: 2))
                                    .position(
                                        x: max(24, min(proxy.size.width - 24, target.x * proxy.size.width)),
                                        y: max(24, min(proxy.size.height - 24, target.y * proxy.size.height))
                                    )
                                    .onTapGesture {
                                        guard session else { return }
                                        hits += 1
                                        attempts += 1
                                        moveTarget()
                                    }
                                if !session {
                                    Text("PRESS START")
                                        .font(.title3.bold())
                                        .foregroundStyle(.white.opacity(0.8))
                                }
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                        }
                        .frame(height: 280)

                        Button(session ? "END SESSION" : "START PRACTICE") {
                            session.toggle()
                            if session {
                                hits = 0
                                attempts = 0
                                moveTarget()
                            }
                        }
                        .buttonStyle(PrimaryButtonStyle())
                    }
                    .padding(16)
                    .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 22))

                    VStack(alignment: .leading, spacing: 14) {
                        Text("SETTINGS GUIDE")
                            .font(.headline)
                        settingRow(title: "Sensitivity reference", value: $sensitivity, range: 1...100)
                        settingRow(title: "Fire button size reference", value: $fireButtonSize, range: 30...100)
                        Text("These are practice notes only. They do not change in-game settings automatically. Apply values manually in Free Fire's settings and adjust to your comfort.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(16)
                    .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 22))

                    Button("RESET STATS") {
                        hits = 0
                        attempts = 0
                        session = false
                    }
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 20)
                }
                .padding()
            }
            .background(Color(red: 0.035, green: 0.045, blue: 0.065))
            .navigationBarHidden(true)
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("HEADSHOT")
                    .font(.system(size: 27, weight: .black, design: .rounded))
                Text("AIM TRAINER  •  iOS")
                    .font(.caption.weight(.bold))
                    .tracking(2)
                    .foregroundStyle(.red)
            }
            Spacer()
            Image(systemName: "scope")
                .font(.system(size: 34, weight: .medium))
                .foregroundStyle(.red)
        }
        .padding(.vertical, 8)
    }

    private func statCard(title: String, value: String) -> some View {
        VStack(spacing: 5) {
            Text(value).font(.title2.bold()).monospacedDigit()
            Text(title).font(.system(size: 9, weight: .bold)).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))
    }

    private func settingRow(title: String, value: Binding<Double>, range: ClosedRange<Double>) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            HStack {
                Text(title).font(.subheadline)
                Spacer()
                Text("\(Int(value.wrappedValue))").font(.subheadline.bold()).monospacedDigit()
            }
            Slider(value: value, in: range)
                .tint(.red)
        }
    }

    private func moveTarget() {
        target = CGPoint(x: Double.random(in: 0.12...0.88), y: Double.random(in: 0.12...0.88))
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(Color.red.opacity(configuration.isPressed ? 0.65 : 1), in: RoundedRectangle(cornerRadius: 14))
            .foregroundStyle(.white)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
    }
}
