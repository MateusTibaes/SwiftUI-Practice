import SwiftUI

struct ContentView: View{
    // MARK: - State
    // @State creates a "reactive variable"
    // Whenever it changes, the UI is automatically updated
    @State private var isGreen = true
    var body: some View {
        VStack {
            // Top text with style
            Text("Top of the Screen")
                .font(.headline) // font style
                .foregroundStyle(.red) // text color
            
            Spacer () // pushes the next content downward
            
            // Row with icons and text (HStack = horizontal stack)
            HStack {
                Text ("⭐️")
                Text ("Middle of the Screen")
                Text ("⭐️")
            }
            .font(.title) // applies to all texts inside HStack
            
            Spacer() // pushes the next content further down
            
            //button that toggles the color
            Button(isGreen ? "Switch to Purple" : "Switch to Green") {
                // withAnimation makes the transition smooth
                withAnimation(.easeInOut) {
                    isGreen.toggle() // flips the value (true to false)
                }
            }
            .padding(.bottom, 8) // spacing below the button
            
            // Block that changes color based on the state
            ZStack {
                // Ternary operator: shorthand if/else
                // if isGreen == true -> green, else -> purple
                isGreen ? Color.green : Color.purple
                
                Text("Background with ZStack")
                    .font(.largeTitle)
                    .foregroundColor(.white) //white text above the backg
            }
            .frame(height: 150) // Fixed height
            .cornerRadius(12) // rounded corners
            .padding(.horizontal) // horizontal spacing
        }
        .padding() // overall padding for the VStack
    }
}

// MARK: - Preview
// This shows a live preview in Xcode
#Preview {
    ContentView()
}
