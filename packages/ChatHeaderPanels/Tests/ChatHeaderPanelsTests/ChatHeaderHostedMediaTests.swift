import LoomAppKit
import XCTest
@testable import ChatHeaderPanels

final class ChatHeaderHostedMediaTests: XCTestCase {
    func testReplacedMediaStopsAndTheNextInheritsPlayback() {
        let slot = HeaderMediaSlot(), first = LoomHostedArtwork(), second = LoomHostedArtwork()
        slot.replace(first, animated: false)
        XCTAssertFalse(first.isPlayable)
        slot.setPlayable(true)
        XCTAssertTrue(first.isPlayable)
        slot.replace(second, animated: false)
        XCTAssertFalse(first.isPlayable)
        XCTAssertTrue(second.isPlayable)
        XCTAssertTrue(second.layer.superlayer === slot.layer)
        slot.replace(nil, animated: false)
        XCTAssertFalse(second.isPlayable)
        XCTAssertNil(slot.content)
    }

    func testActivityPlaybackFollowsItsPanel() {
        let activity = ActivitySurfaceHost(nil, ancestor: "p1|open")
        XCTAssertTrue(activity.playsMedia)
        XCTAssertEqual(activity.playbackVisibleAncestorID, "p1|open")
    }

    func testTransitionCurvesKeepTheirLoomNames() {
        XCTAssertEqual(ChatHeaderLoomMotion(.immediate), ChatHeaderLoomMotion.none)
        XCTAssertEqual(ChatHeaderLoomMotion(.animated(duration: 0.2, curve: .easeOut)), .init(duration: 0.2, curve: "easeOut"))
        XCTAssertEqual(ChatHeaderLoomMotion(.animated(duration: 0.2, curve: .easeInEaseOut)).curve, "easeInOut")
        XCTAssertEqual(ChatHeaderLoomMotion(.animated(duration: 0.2, curve: .spring)).curve, "easeInOut")
        XCTAssertEqual(ChatHeaderLoomMotion(.animated(duration: 0.2, curve: .default)).curve, "default")
    }
}
