import XCTest
@testable import CarPosition

@MainActor
final class TutorialTests: XCTestCase {
    func testTheTutorialOpensByItselfOnlyTheFirstTime() throws {
        let suite = "TutorialTests-\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let preferences = TutorialPreferences(defaults: defaults)

        XCTAssertTrue(preferences.consumeFirstTime())
        XCTAssertFalse(preferences.consumeFirstTime())
        XCTAssertFalse(TutorialPreferences(defaults: defaults).consumeFirstTime())
    }

    func testScenesGoFromTheSillToTheGuide() {
        XCTAssertEqual(TutorialStep.allCases.first, .sill)
        XCTAssertNil(TutorialStep.sill.previous)
        XCTAssertEqual(TutorialStep.sillFront.next, .cushion)
        XCTAssertEqual(TutorialStep.firstSeatStep, .cushion)
        XCTAssertNil(TutorialStep.guide.next)
        XCTAssertEqual(TutorialStep.allCases.filter(\.showsDoor), [.sill, .sillRear, .sillFront])
    }

    func testTheAnimationAdvancesHoldsAndRepeats() {
        // Dura 2 s y se queda quieta 1,5 s al final.
        XCTAssertEqual(TutorialScene.progress(elapsed: 0, duration: 2), 0)
        XCTAssertEqual(TutorialScene.progress(elapsed: 1, duration: 2), 0.5, accuracy: 1e-9)
        XCTAssertEqual(TutorialScene.progress(elapsed: 3, duration: 2), 1)
        XCTAssertEqual(TutorialScene.progress(elapsed: 4.5, duration: 2), 0.5, accuracy: 1e-9)
    }

    func testAnimationSegments() {
        XCTAssertEqual(segment(0.1, from: 0.2, to: 0.6), 0)
        XCTAssertEqual(segment(0.4, from: 0.2, to: 0.6), 0.5, accuracy: 1e-9)
        XCTAssertEqual(segment(0.9, from: 0.2, to: 0.6), 1)
    }
}
