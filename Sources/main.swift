import SwiftUI
import AppKit

@main
struct HoldOnToMyTextsSwiftApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
    }
}

struct ContentView: View {
    @State private var text: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Hold on to my Texts For Me")
                .font(.headline)
                .padding(.top)

            TextEditor(text: $text)
                .font(.system(size: 14))
                .scrollContentBackground(.hidden)
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.6), lineWidth: 2)
                )
                .cornerRadius(12)
                .padding(15)
                .overlay(
                    Group {
                        if text.isEmpty {
                            VStack {
                                Spacer()
                                HStack {
                                    Text("Paste your texts here...")
                                        .foregroundColor(.gray.opacity(0.5))
                                        .font(.system(size: 14))
                                    Spacer()
                                }
                                .padding(.leading, 20)
                                .padding(.bottom, 15)
                            }
                        }
                    }
                )
                .frame(height: 300)
        }
        .padding(20)
        .frame(width: 500, height: 400)
        .background(Color(NSColor.windowBackgroundColor))
    }
}
