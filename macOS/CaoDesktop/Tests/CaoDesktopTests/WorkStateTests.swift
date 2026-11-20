import XCTest
@testable import CaoDesktop

final class WorkStateTests: XCTestCase {
    func testReceiptRequiresReceivedRequestAndResetRestoresInitialState() {
        let state = WorkState()
        state.showReceipt()
        XCTAssertFalse(state.receiptOpen)
        XCTAssertEqual(state.selection, .conversation)

        state.receiveExample()
        XCTAssertTrue(state.received)
        XCTAssertFalse(state.receiptOpen)
        XCTAssertEqual(state.selection, .queue)

        state.showReceipt()
        XCTAssertTrue(state.receiptOpen)
        XCTAssertEqual(state.selection, .receipt)

        state.reset()
        XCTAssertFalse(state.received)
        XCTAssertFalse(state.receiptOpen)
        XCTAssertEqual(state.selection, .conversation)
    }
}
