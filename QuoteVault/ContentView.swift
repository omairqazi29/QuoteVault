import SwiftUI

struct Quote {
    let text: String
    let author: String
}

struct ContentView: View {
    @State private var currentQuote: Quote
    @State private var savedQuotes: [Quote] = []

    let quotes = [
        Quote(text: "The only way to do great work is to love what you do.", author: "Steve Jobs"),
        Quote(text: "Innovation distinguishes between a leader and a follower.", author: "Steve Jobs"),
        Quote(text: "Life is what happens when you're busy making other plans.", author: "John Lennon"),
        Quote(text: "The future belongs to those who believe in the beauty of their dreams.", author: "Eleanor Roosevelt"),
        Quote(text: "It is during our darkest moments that we must focus to see the light.", author: "Aristotle"),
        Quote(text: "The only impossible journey is the one you never begin.", author: "Tony Robbins"),
        Quote(text: "In the end, we only regret the chances we didn't take.", author: "Lewis Carroll"),
        Quote(text: "Life is 10% what happens to us and 90% how we react to it.", author: "Charles R. Swindoll"),
        Quote(text: "Your time is limited, don't waste it living someone else's life.", author: "Steve Jobs"),
        Quote(text: "The best time to plant a tree was 20 years ago. The second best time is now.", author: "Chinese Proverb")
    ]

    init() {
        _currentQuote = State(initialValue: Quote(text: "The only way to do great work is to love what you do.", author: "Steve Jobs"))
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Spacer()

                VStack(spacing: 20) {
                    Image(systemName: "quote.bubble.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)

                    Text(currentQuote.text)
                        .font(.title2)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)

                    Text("— \(currentQuote.author)")
                        .font(.title3)
                        .foregroundColor(.secondary)
                        .italic()
                }
                .padding()

                Spacer()

                HStack(spacing: 20) {
                    Button(action: {
                        if !savedQuotes.contains(where: { $0.text == currentQuote.text }) {
                            savedQuotes.append(currentQuote)
                        }
                    }) {
                        HStack {
                            Image(systemName: "heart.fill")
                            Text("Save")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.pink)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }

                    Button(action: {
                        currentQuote = quotes.randomElement() ?? currentQuote
                    }) {
                        HStack {
                            Image(systemName: "arrow.clockwise")
                            Text("New Quote")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
            .navigationTitle("QuoteVault")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: SavedQuotesView(quotes: savedQuotes)) {
                        Image(systemName: "bookmark.fill")
                    }
                }
            }
        }
    }
}

struct SavedQuotesView: View {
    let quotes: [Quote]

    var body: some View {
        List(quotes.indices, id: \.self) { index in
            VStack(alignment: .leading, spacing: 10) {
                Text(quotes[index].text)
                    .font(.body)
                Text("— \(quotes[index].author)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .italic()
            }
            .padding(.vertical, 5)
        }
        .navigationTitle("Saved Quotes")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ContentView()
}
