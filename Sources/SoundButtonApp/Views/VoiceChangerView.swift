import SwiftUI

struct VoiceChangerView: View {
    @StateObject private var audio = AudioManager.shared
    @State private var selectedEffect: VoiceEffect = .normal
    @State private var pulse = false

    @Environment(\.horizontalSizeClass) var horizontalSizeClass

    private var isPad: Bool { horizontalSizeClass == .regular }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 26) {
                        headerSection
                        meterSection
                        recordButtonSection

                        if audio.recordingURL != nil {
                            effectsSection
                            playButtonSection
                        }
                    }
                    .padding(20)
                    .frame(
                        maxWidth: isPad ? 700 : .infinity,
                        alignment: .center
                    )
                }
            }
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Voice Changer")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(Color.primaryText)
                }
            }
            .onAppear { audio.requestMicrophonePermission() }
            .onChange(of: audio.isRecording) { isRecording in
                if isRecording {
                    withAnimation(.easeInOut(duration: 1.1).repeatForever(autoreverses: true)) {
                        pulse = true
                    }
                } else {
                    pulse = false
                }
            }
        }
    }

    // MARK: - Sections

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Voice Changer")
                .font(.display)
                .foregroundColor(Color.primaryText)
            Text("Record your voice, pick an effect, and play it back.")
                .font(.caption)
                .foregroundColor(Color.secondaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// Animated recording level meter visualization.
    private var meterSection: some View {
        ZStack {
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .stroke(
                        audio.isRecording ? Color.roseSand : Color.borderColor,
                        lineWidth: 2
                    )
                    .scaleEffect(
                        audio.isRecording ? 1.0 + 0.35 * Double(index) : 1.0,
                        anchor: .center
                    )
                    .opacity(audio.isRecording ? 0.85 : 0.35)
                    .animation(
                        .easeInOut(duration: 1.2)
                        .repeatForever(autoreverses: true)
                        .delay(0.18 * Double(index)),
                        value: audio.isRecording
                    )
            }

            if audio.isRecording {
                Text(formatTime(audio.elapsedTime))
                    .font(.system(size: 17, weight: .semibold, design: .default).monospacedDigit())
                    .foregroundColor(Color.roseSand)
            }
        }
        .frame(height: 150)
    }

    private var recordButtonSection: some View {
        Button {
            if audio.isRecording {
                audio.stopRecording()
                Haptics.tap(.medium)
            } else {
                audio.startRecording()
                Haptics.tap(.light)
            }
        } label: {
            HStack(spacing: 10) {
                Image(systemName: audio.isRecording ? "stop.fill" : "mic.fill")
                Text(audio.isRecording ? "Stop Recording" : "Record Voice")
            }
            .font(.system(size: 20, weight: .semibold, design: .default))
            .foregroundColor(Color(light: Color.deepPurple, dark: Color.paperWhite))
            .frame(maxWidth: .infinity, minHeight: 72)
            .background(audio.isRecording ? Color.productRed : Color.roseSand)
            .cornerRadius(.radiusLg, style: .continuous)
            .shadow(
                color: (audio.isRecording ? Color.productRed : Color.roseSand).opacity(0.45),
                radius: isPad ? 20 : 14,
                x: 0,
                y: pulse && audio.isRecording ? 10 : 6
            )
            .scaleEffect(pulse && audio.isRecording ? 1.03 : 1.0)
        }
        .buttonStyle(.plain)
    }

    private var effectsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Effect")
                .font(.caption)
                .foregroundColor(Color.secondaryText)
                .frame(maxWidth: .infinity, alignment: .leading)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(VoiceEffect.allCases) { effect in
                        EffectCard(
                            effect: effect,
                            isSelected: selectedEffect == effect
                        ) {
                            Haptics.tap(.light)
                            selectedEffect = effect
                            audio.applyEffect(effect)
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var playButtonSection: some View {
        Button {
            Haptics.tap(.light)
            audio.applyEffect(selectedEffect)
            audio.playRecording()
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "play.fill")
                Text("Play Recording")
            }
            .font(.system(size: 18, weight: .semibold, design: .default))
            .foregroundColor(Color(light: Color.deepPurple, dark: Color.paperWhite))
            .frame(maxWidth: .infinity, minHeight: 56)
            .background(Color.roseSand)
            .cornerRadius(.radiusMd, style: .continuous)
            .shadow(color: Color.roseSand.opacity(0.5), radius: 12, x: 0, y: 6)
        }
        .buttonStyle(.plain)
        .disabled(audio.isRecording)
        .opacity(audio.isRecording ? 0.5 : 1.0)
    }

    // MARK: - Helpers

    private func formatTime(_ seconds: TimeInterval) -> String {
        let total = Int(seconds)
        let minutes = total / 60
        let remainder = total % 60
        return String(format: "%02d:%02d", minutes, remainder)
    }
}
