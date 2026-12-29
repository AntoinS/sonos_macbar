import Testing
@testable import sonos_macbar

struct AudioSliderScaleTests {
    @Test func fineControlExpandsTheLowerHalf() {
        let scale = AudioSliderScale.fineLowVolume
        #expect(scale.position(for: 50, in: 0...100) == 0.7)
        #expect(scale.value(at: 0.35, in: 0...100) == 25)
        #expect(scale.value(at: 0.70, in: 0...100) == 50)
        #expect(scale.value(at: 0.85, in: 0...100) == 75)
        #expect(scale.value(at: -0.1, in: 0...100) == 0)
        #expect(scale.value(at: 1.1, in: 0...100) == 100)
    }

    @Test func everyVolumeStepHasADistinctPositionAndRoundTrips() {
        for scale in [AudioSliderScale.linear, .fineLowVolume] {
            var previous = -1.0
            for value in 0...100 {
                let position = scale.position(for: value, in: 0...100)
                #expect(position > previous)
                #expect(scale.value(at: position, in: 0...100) == value)
                previous = position
            }
        }
    }

    @Test func linearScaleKeepsVolumeAndEqualizerCentered() {
        let scale = AudioSliderScale.linear
        #expect(scale.position(for: 50, in: 0...100) == 0.5)
        #expect(scale.position(for: 0, in: -15...15) == 0.5)
        #expect(scale.value(at: 0.25, in: -10...10) == -5)
    }
}
