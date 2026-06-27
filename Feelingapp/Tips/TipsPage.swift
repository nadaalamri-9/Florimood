//
//  TipsPage.swift
//  Feelingapp
//
//  Created by Norah on 06/07/1447 AH.
//

import SwiftUI

struct TipContentView: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 14) {
            Text(title)
                .font(.title3.bold())
                .foregroundColor(.darkText)
                .multilineTextAlignment(.center)

            Text(subtitle)
                .font(.body)
                .foregroundColor(.darkText.opacity(0.75))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 30)
        }
    }
}
// MARK: - Tips Sheet

struct AngerTipsFullSheet: View {
@Environment(\.dismiss) private var dismiss
@State private var step: Step = .pause

enum Step {
    case pause, name, delay
}

var body: some View {
    ZStack {
        Color.appBG.ignoresSafeArea()

        VStack(spacing: 0) {

            // Top bar
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .foregroundStyle(Color.darkText)
                        .padding(10)
                        .background(Color.white.opacity(0.9))
                        .clipShape(Circle())
                }

                Spacer()

                Text("Calming tips")
                    .font(.headline.bold())
                    .foregroundStyle(Color.darkText)

                Spacer()

                Color.clear.frame(width: 42, height: 42)
            }
            .padding(.horizontal, 18)
            .padding(.top, 12)

            Spacer()

            // Content
            Group {
                switch step {
                case .pause:
                    TipContentView(
                        title: "Pause before reacting",
                        subtitle: "Give yourself 10 seconds"
                    )

                case .name:
                    TipContentView(
                        title: "Name your feeling",
                        subtitle: #"Try: "I feel angry because...""#
                    )

                case .delay:
                    TipContentView(
                        title: "Delay action",
                        subtitle: "It’s okay to decide later"
                    )
                }
            }

            Spacer()

            // Bottom button
            if step == .delay {
                Button {
                    dismiss()
                } label: {
                    Text("I feel better")
                        .font(.headline.bold())
                        .foregroundColor(.darkText)
                        .frame(width: 220, height: 50)
                        .background(Color.white.opacity(0.92))
                        .cornerRadius(20)
                        .shadow(color: .black.opacity(0.15),
                                radius: 1, x: 0, y: 5)
                }
                .padding(.bottom, 40)

            } else {
                Button {
                    goNext()
                } label: {
                    Image(systemName: "arrow.right")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.darkText)
                        .frame(width: 52, height: 52)
                        .background(Color.white.opacity(0.92))
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.15),
                                radius: 1, x: 0, y: 5)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

private func goNext() {
    withAnimation(.easeInOut) {
        switch step {
        case .pause:
            step = .name
        case .name:
            step = .delay
        case .delay:
            break
        }
    }
}
}

