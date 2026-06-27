//
//  EmotionCard.swift
//  Feelingapp
//
//  Created by Norah on 02/07/1447 AH.
//

import SwiftUI

@ViewBuilder
func emotionCard<Destination: View>(
    image: Image,
    title: String,
    spacing: CGFloat,
    destination: Destination,
    ImageSize:CGSize
) -> some View {

    VStack(spacing: spacing) {
        NavigationLink {
            destination
        } label: {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(red: 255/255, green: 248/255, blue: 242/255))
                .frame(width: 110, height: 120)
                .shadow(radius: 3)
                .overlay {
                    Text(title)
                        .font(.caption2)
                        .fontWeight(.light)
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,3)
                }
        }
        .buttonStyle(.plain)

        image
            .resizable()
            .scaledToFit()
            .frame(width: ImageSize.width, height: ImageSize.height)
    }
}



