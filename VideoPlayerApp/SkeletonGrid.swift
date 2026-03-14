//
//  SkeletonGrid.swift
//  VideoPlayerApp
//
//  Created by Anshika Jain on 14/03/26.
//

import SwiftUI

struct ShimmerEffect: ViewModifier {
    @State private var phase: CGFloat = 0
    
    func body(content: Content) -> some View {
        content
            .overlay(
                GeometryReader { geo in
                    LinearGradient(
                        gradient: Gradient(stops: [
                            .init(color: .clear, location: 0.3),
                            .init(color: Color.white.opacity(0.5), location: 0.5),
                            .init(color: .clear, location: 0.7)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .scaleEffect(3)
                    .offset(x: -geo.size.width + (geo.size.width * 2 * phase))
                    .onAppear {
                        withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                            phase = 1
                        }
                    }
                }
            )
            .mask(content)
    }
}

extension View {
    func shimmer() -> some View {
        self.modifier(ShimmerEffect())
    }
}

struct SkeletonVideoCard: View {
    var body: some View {
        VStack(alignment: .leading) {
            // Image Placeholder
            RoundedRectangle(cornerRadius: 5)
                .fill(Color.gray.opacity(0.3))
                .frame(width: (UIScreen.main.bounds.width - 52) / 3.0,
                       height: (UIScreen.main.bounds.width - 52) / 3.0)
                .shimmer()

            // Name Placeholder
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 80, height: 10)
                .shimmer()

            // Duration Placeholder
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 8)
                .shimmer()
        }
    }
}

struct SkeletonGrid: View {
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(0..<12, id: \.self) { _ in
                SkeletonVideoCard()
            }
        }
        .padding()
    }
}
