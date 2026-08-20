import SwiftUI
import MMNumberKeyboard

@main
struct MainApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var amount = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Enter Amount:")
                .font(.headline)

            MMNumberTextField(text: $amount, placeholder: "0.00", allowsDecimalPoint: true)
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray, lineWidth: 1))

            Text("Current Value: \(amount)")
                .foregroundColor(.secondary)
        }
        .padding()
    }
}


struct MMNumberTextField: UIViewRepresentable {
    @Binding var text: String
    var placeholder: String = ""
    var allowsDecimalPoint: Bool = true
    var returnKeyTitle: String = "Done"

    func makeUIView(context: Context) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.delegate = context.coordinator

        // Configure MMNumberKeyboard
        let keyboard = MMNumberKeyboard(frame: .zero)
        keyboard.allowsDecimalPoint = allowsDecimalPoint
        keyboard.returnKeyTitle = returnKeyTitle
        keyboard.delegate = context.coordinator

        textField.inputView = keyboard
        return textField
    }

    func updateUIView(_ uiView: UITextField, context: Context) {
        uiView.text = text
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    // MARK: - Coordinator
    class Coordinator: NSObject, UITextFieldDelegate, MMNumberKeyboardDelegate {
        var parent: MMNumberTextField

        init(_ parent: MMNumberTextField) {
            self.parent = parent
        }

        // MMNumberKeyboardDelegate
        func numberKeyboard(_ numberKeyboard: MMNumberKeyboard, insertText text: String) -> Bool {
            parent.text.append(text)
            return true
        }

        private func numberKeyboardDidDeleteBackward(_ numberKeyboard: MMNumberKeyboard) {
            if !parent.text.isEmpty {
                parent.text.removeLast()
            }
        }

        func numberKeyboardShouldReturn(_ numberKeyboard: MMNumberKeyboard) -> Bool {
            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
            return true
        }
    }
}

#Preview {
    ContentView()
}
