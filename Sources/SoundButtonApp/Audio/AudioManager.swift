import AVFoundation
import SwiftUI

/// Central audio engine:
/// - plays synthesized soundboard sounds
/// - records from the microphone
/// - plays the recording back through a configurable effect chain
final class AudioManager: ObservableObject {
    static let shared = AudioManager()

    private let engine = AVAudioEngine()
    private let player = AVAudioPlayerNode()

    // Effect chain: player → pitch → delay → reverb → main mixer
    private let pitchNode = AVAudioUnitTimePitch()
    private let delayNode = AVAudioUnitDelay()
    private let reverbNode = AVAudioUnitReverb()

    @Published private(set) var isRecording = false
    @Published private(set) var elapsedTime: TimeInterval = 0
    @Published private(set) var recordingURL: URL?

    private var recordedSamples: [Float] = []
    private var recordTimer: Timer?
    private var recordingFormat: AVAudioFormat?

    private init() {
        engine.attach(player)
        engine.attach(pitchNode)
        engine.attach(delayNode)
        engine.attach(reverbNode)

        engine.connect(player, to: pitchNode, format: nil)
        engine.connect(pitchNode, to: delayNode, format: nil)
        engine.connect(delayNode, to: reverbNode, format: nil)
        engine.connect(reverbNode, to: engine.mainMixerNode, format: nil)

        try? engine.start()
    }

    // MARK: - Soundboard playback

    func playSound(_ buffer: AVAudioPCMBuffer) {
        if !engine.isRunning { try? engine.start() }
        player.stop()
        player.scheduleBuffer(buffer, at: nil, options: .interrupts)
        player.play()
    }

    // MARK: - Voice effects

    /// Configures the effect chain for the selected voice effect.
    func applyEffect(_ effect: VoiceEffect) {
        switch effect {
        case .normal:
            pitchNode.pitch = 0
            pitchNode.rate = 1.0
            delayNode.wetDryMix = 0
            reverbNode.wetDryMix = 0

        case .chipmunk:
            pitchNode.pitch = 1300      // ~one octave + a third up
            pitchNode.rate = 1.08
            delayNode.wetDryMix = 0
            reverbNode.wetDryMix = 5

        case .deep:
            pitchNode.pitch = -900
            pitchNode.rate = 0.94
            delayNode.wetDryMix = 0
            reverbNode.wetDryMix = 10

        case .robot:
            pitchNode.pitch = 600
            pitchNode.rate = 1.0
            delayNode.delayTime = 0.035
            delayNode.feedback = 40
            delayNode.wetDryMix = 32
            reverbNode.wetDryMix = 12

        case .echo:
            pitchNode.pitch = 0
            pitchNode.rate = 1.0
            delayNode.delayTime = 0.30
            delayNode.feedback = 55
            delayNode.wetDryMix = 50
            reverbNode.wetDryMix = 15

        case .reverb:
            pitchNode.pitch = 0
            pitchNode.rate = 1.0
            delayNode.wetDryMix = 0
            reverbNode.wetDryMix = 75
            reverbNode.factoryPreset = .largeHall2
        }
    }

    // MARK: - Recording

    func requestMicrophonePermission() {
        AVAudioSession.sharedInstance().requestRecordPermission { _ in }
    }

    func startRecording() {
        do {
            try AVAudioSession.sharedInstance()
                .setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker, .allowBluetooth])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Audio session setup failed: \(error)")
        }

        recordedSamples.removeAll()
        elapsedTime = 0
        recordingURL = nil

        let inputNode = engine.inputNode
        recordingFormat = inputNode.outputFormat(forBus: 0)

        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { [weak self] buffer, _ in
            guard let self = self, let format = self.recordingFormat else { return }
            let channel = buffer.floatChannelData![0]
            for i in 0..<Int(buffer.frameLength) {
                self.recordedSamples.append(channel[i])
            }
            DispatchQueue.main.async {
                self.elapsedTime = Double(self.recordedSamples.count) / format.sampleRate
            }
        }

        try? engine.start()
        isRecording = true

        recordTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if self.elapsedTime >= 120 {   // safety cap (~2 minutes in memory)
                self.stopRecording()
            }
        }
    }

    @discardableResult
    func stopRecording() -> URL? {
        engine.inputNode.removeTap(onBus: 0)
        recordTimer?.invalidate()
        recordTimer = nil
        isRecording = false
        elapsedTime = 0

        guard !recordedSamples.isEmpty, let format = recordingFormat else {
            return nil
        }

        let url = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("voice_recording.caf")
        try? FileManager.default.removeItem(at: url)

        let frameCount = recordedSamples.count
        guard let buffer = AVAudioPCMBuffer(
            pcmFormat: format,
            frameCapacity: AVAudioFrameCount(frameCount)
        ) else { return nil }
        buffer.frameLength = AVAudioFrameCount(frameCount)
        let destination = buffer.floatChannelData![0]
        for i in 0..<frameCount { destination[i] = recordedSamples[i] }

        do {
            let file = try AVAudioFile(forWriting: url, settings: format.settings)
            try file.write(from: buffer)
            recordingURL = url
            return url
        } catch {
            print("Recording write failed: \(error)")
            return nil
        }
    }

    /// Plays the last recording through the currently configured effect chain.
    func playRecording() {
        guard let url = recordingURL else { return }
        player.stop()
        do {
            let file = try AVAudioFile(forReading: url)
            player.scheduleFile(file, at: nil, options: .interrupts)
            player.play()
        } catch {
            print("Playback failed: \(error)")
        }
    }
}
