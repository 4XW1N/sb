import SwiftUI

struct SoundboardView: View {
    let sounds = Sound.defaults
    @Environment(\.horizontalSizeClass) var horizontalSizeClass

    private var columns: [GridItem] {
        let count = horizontalSizeClass == .regular ? 4 : 2
        return Array(repeating: GridItem(.flexible(), spacing: 16), count: count)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    Text("Soundboard")
                        .font(.display)
                        .foregroundColor(Color.primaryText)

                    Text("Tap any button to play a sound. Built for iPhone and iPad.")
                        .font(.caption)
                        .foregroundColor(Color.secondaryText)

                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(sounds) { sound in
                            SoundButton(sound: sound)
                        }
                    }
                }
                .padding(20)
                .frame(
                    maxWidth: horizontalSizeClass == .regular ? 760 : .infinity,
                    alignment: .center
                )
            }
            .background(Color.appBackground.ignoresSafeArea())
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Soundboard")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(Color.primaryText)
                }
            }
        }
    }
}
