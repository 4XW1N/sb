import AVFoundation

/// Synthesizes short PCM sounds on demand — no bundled audio assets required.
final class SoundGenerator {
    static let shared = SoundGenerator()
    private let sampleRate: Double = 44_100

    private lazy var format: AVAudioFormat = {
        AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1)!
    }()

    /// Renders `duration` seconds of audio using `render(t)` where t is 0…1.
    /// A short attack/release envelope prevents clicks at the edges.
    private func makeBuffer(duration: Double, render: @escaping (Double) -> Float) -> AVAudioPCMBuffer {
        let frameCount = Int(sampleRate * duration)
        guard let buffer = AVAudioPCMBuffer(
            pcmFormat: format,
            frameCapacity: AVAudioFrameCount(frameCount)
        ) else {
            preconditionFailure("Could not create audio buffer")
        }
        buffer.frameLength = AVAudioFrameCount(frameCount)
        let channel = buffer.floatChannelData![0]
        let total = Double(max(frameCount - 1, 1))
        let attackFrames = max(sampleRate * 0.005, 1)   // 5 ms attack
        let releaseFrames = max(sampleRate * 0.08, 1)   // 80 ms release

        for i in 0..<frameCount {
            let t = Double(i) / total
            var sample = render(t)

            var envelope: Float = 1.0
            if Double(i) < attackFrames {
                envelope = Float(Double(i) / attackFrames)
            } else if Double(i) > Double(frameCount) - releaseFrames {
                envelope = Float((Double(frameCount) - Double(i)) / releaseFrames)
            }
            channel[i] = sample * envelope * 0.30
        }
        return buffer
    }

    func buffer(for sound: Sound) -> AVAudioPCMBuffer {
        switch sound.type {
        case .tone(let frequency, let duration):
            return makeBuffer(duration: duration) { t in
                Float(sin(2.0 * Double.pi * frequency * t))
            }

        case .chord(let frequencies, let duration):
            return makeBuffer(duration: duration) { t in
                let sum = frequencies.reduce(0.0) { $0 + sin(2.0 * Double.pi * $1 * t) }
                return Float(sum / Double(frequencies.count))
            }

        case .sweep(let fromFrequency, let toFrequency, let duration):
            return makeBuffer(duration: duration) { t in
                // Integrate instantaneous frequency for a smooth pitch glide
                let phase = 2.0 * Double.pi * (
                    fromFrequency * t + 0.5 * (toFrequency - fromFrequency) * t * t
                )
                return Float(sin(phase))
            }

        case .noise(let duration):
            return makeBuffer(duration: duration) { _ in
                Float.random(in: -1...1)
            }
        }
    }
}
