//
//  HelpChatView.swift
//  Mingle
//
//  Created by Sunny on 11/5/25.
//

import SwiftUI

struct HelpChatView: View {
    @Environment(\.dismiss) var dismiss
    @State private var messages: [(String, Bool)] = [
        ("Hi! I’m the Mingle Assistant 👋 How can I help you today?", false)
    ]
    @State private var inputText = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollViewReader { proxy in
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(Array(messages.enumerated()), id: \.offset) { _, msg in
                                messageBubble(text: msg.0, isUser: msg.1)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 10)
                        .onChange(of: messages.count) { _ in
                            withAnimation {
                                proxy.scrollTo(messages.count - 1)
                            }
                        }
                    }
                }

                // Enter Message space
                HStack(spacing: 10) {
                    TextField("Type your question...", text: $inputText)
                        .padding(10)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(20)
                        .foregroundColor(.white)
                        .focused($isFocused)
                        .onSubmit {
                            Task { await sendMessage() }
                        }

                    Button {
                        Task { await sendMessage() }
                    } label: {
                        Text("Send")
                            .fontWeight(.semibold)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                LinearGradient(
                                    colors: [Color.purple, Color.pink.opacity(0.8)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(20)
                    }
                    .disabled(inputText.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding()
                .background(Color.black.opacity(0.1))
            }
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.2, green: 0.1, blue: 0.4),
                        Color(red: 0.7, green: 0.5, blue: 0.9)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Help Chat")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { dismiss() }) {
                        HStack {
                            Image(systemName: "chevron.left")
                            Text("Back")
                        }
                        .foregroundColor(.white)
                    }
                }
            }
        }
    }

    // MARK: - Send Message
    func sendMessage() async {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }

        messages.append((text, true))
        inputText = ""
        isFocused = false

        do {
            let reply = try await AIService.shared.ask(question: text)
            messages.append((reply, false))
        } catch {
            messages.append(("Error: \(error.localizedDescription)", false))
        }
    }

    // MARK: Message Bubble
    @ViewBuilder
    func messageBubble(text: String, isUser: Bool) -> some View {
        HStack {
            if isUser { Spacer() }

            Text(try! AttributedString(markdown: text))
                .padding(12)
                .foregroundColor(isUser ? .white : .black)
                .background(
                    isUser
                    ? AnyView(
                        LinearGradient(
                            colors: [Color.purple.opacity(0.9), Color.pink.opacity(0.8)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    : AnyView(
                        Color.white.opacity(0.85)
                    )
                )
                .cornerRadius(16)
                .frame(maxWidth: UIScreen.main.bounds.width * 0.75,
                       alignment: isUser ? .trailing : .leading)
                .textSelection(.enabled)

            if !isUser { Spacer() }
        }
    }
}

#Preview {
    HelpChatView()
}


