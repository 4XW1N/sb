import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SoundboardView()
                .tabItem {
                    Image(systemName: "speaker.wave.2.fill")
                    Text("Soundboard")
                }

            VoiceChangerView()
                .tabItem {
                    Image(systemName: "mic.fill")
                    Text("Voice Changer")
                }
        }
        .tint(Color.roseSand)
    }
}
