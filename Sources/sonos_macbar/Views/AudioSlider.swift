import SwiftUI

enum AudioSliderScale {
    case linear
    case fineLowVolume

    private var midpoint: CGFloat { self == .fineLowVolume ? 0.7 : 0.5 }

    func position(for value: Int, in range: ClosedRange<Int>) -> CGFloat {
        let clamped = min(range.upperBound, max(range.lowerBound, value))
        let fraction = CGFloat(clamped - range.lowerBound) / CGFloat(range.upperBound - range.lowerBound)
        if fraction <= 0.5 {
            return fraction * 2 * midpoint
        }
        return midpoint + (fraction - 0.5) * 2 * (1 - midpoint)
    }

    func value(at position: CGFloat, in range: ClosedRange<Int>) -> Int {
        let progress = min(1, max(0, position))
        let fraction = progress <= midpoint
            ? 0.5 * progress / midpoint
            : 0.5 + 0.5 * (progress - midpoint) / (1 - midpoint)
        return range.lowerBound + Int((fraction * CGFloat(range.upperBound - range.lowerBound)).rounded())
    }
}

struct AudioSlider: View {
    let title: String
    let value: Int
    let range: ClosedRange<Int>
    var scale: AudioSliderScale = .linear
    var isDimmed = false
    var displayValue: (Int) -> String = { String($0) }
    var spokenValue: ((Int) -> String)?
    var onPreview: (Int) -> Void = { _ in }
    let onCommit: (Int) -> Void

    @State private var draft: Int?
    private let thumbSize: CGFloat = 14

    private var currentValue: Int { draft ?? value }

    var body: some View {
        HStack(spacing: 10) {
            GeometryReader { proxy in
                let width = max(proxy.size.width - thumbSize, 1)
                let offset = width * scale.position(for: currentValue, in: range)

                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color(nsColor: .tertiaryLabelColor).opacity(0.22))
                        .frame(height: 4)

                    Capsule()
                        .fill(Color.primary.opacity(isDimmed ? 0.22 : 0.55))
                        .frame(width: offset + thumbSize / 2, height: 4)

                    Circle()
                        .fill(Color(nsColor: .controlBackgroundColor))
                        .frame(width: thumbSize, height: thumbSize)
                        .overlay(Circle().stroke(Color.primary.opacity(0.14), lineWidth: 1))
                        .shadow(color: .black.opacity(0.12), radius: 2, y: 1)
                        .offset(x: offset)
                }
                .frame(height: 28)
                .contentShape(Rectangle())
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { drag in
                            let value = sliderValue(at: drag.location.x, width: width)
                            draft = value
                            onPreview(value)
                        }
                        .onEnded { drag in
                            let value = sliderValue(at: drag.location.x, width: width)
                            onPreview(value)
                            draft = nil
                            onCommit(value)
                        }
                )
            }
            .frame(height: 28)

            Text(displayValue(currentValue))
                .font(.system(.callout, design: .rounded).monospacedDigit().weight(.medium))
                .foregroundStyle(.secondary)
                .frame(width: 34, alignment: .trailing)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityValue(spokenValue?(currentValue) ?? displayValue(currentValue))
        .accessibilityAdjustableAction { direction in
            let delta: Int
            switch direction {
            case .increment: delta = 1
            case .decrement: delta = -1
            @unknown default: return
            }
            let next = min(range.upperBound, max(range.lowerBound, currentValue + delta))
            guard next != currentValue else { return }
            onPreview(next)
            onCommit(next)
        }
    }

    private func sliderValue(at location: CGFloat, width: CGFloat) -> Int {
        scale.value(at: (location - thumbSize / 2) / width, in: range)
    }
}
