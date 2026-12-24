import SwiftUI
#if os(macOS)
import AppKit
#endif
import XCTest
@testable import Schwelcome

final class SchwelcomeTests: XCTestCase {
    #if os(macOS)
    @MainActor
    func testMacWelcomeScreenRendersFeatureContent() throws {
        guard #available(macOS 13.0, *) else {
            throw XCTSkip("Offscreen rendering requires macOS 13")
        }
        func render(_ features: [Feature]) throws -> Data {
            let screen = SchwelcomeScreen(
                hasLaunchedBefore: .constant(false),
                isPresented: .constant(true),
                features: features
            ).frame(width: 420, height: 360)
            let renderer = ImageRenderer(content: screen)
            renderer.scale = 1
            let image = try XCTUnwrap(renderer.cgImage)
            return try XCTUnwrap(NSBitmapImageRep(cgImage: image).representation(using: .png, properties: [:]))
        }
        let empty = try render([])
        XCTAssertEqual(try render([]), empty, "The empty screen should render consistently")
        let populated = try render([
            Feature(image: "star.fill", title: "Explore", subtitle: "An onboarding feature", color: .blue)
        ])
        XCTAssertNotEqual(populated, empty, "Feature content should affect the rendered screen")
    }
    #endif

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct
        // results.
        XCTAssertEqual(true, true)
    }
}
