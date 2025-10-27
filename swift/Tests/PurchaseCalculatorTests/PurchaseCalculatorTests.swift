
import XCTest
@testable import PurchaseCalculator

final class PurchaseCalculatorTests: XCTestCase {

    func testGoldTier_FirstTimePurchase() {
        // 10000 * 0.8 - 500 = 7500 * 1.03 = 7725
        XCTAssertEqual(calculatePurchaseTotal(price: 10000, userTier: "gold", isFirstTimePurchase: true), 7725)
    }

    func testGoldTier_RepeatPurchase() {
        // 10000 * 0.8 = 8000 * 1.03 = 8240
        XCTAssertEqual(calculatePurchaseTotal(price: 10000, userTier: "gold", isFirstTimePurchase: false), 8240)
    }

    func testSilverTier_FirstTimePurchase() {
        // 10000 * 0.9 - 500 = 8500 * 1.03 = 8755
        XCTAssertEqual(calculatePurchaseTotal(price: 10000, userTier: "silver", isFirstTimePurchase: true), 8755)
    }

    func testSilverTier_RepeatPurchase() {
        // 10000 * 0.9 = 9000 * 1.03 = 9270
        XCTAssertEqual(calculatePurchaseTotal(price: 10000, userTier: "silver", isFirstTimePurchase: false), 9270)
    }

    func testStandardTier_FirstTimePurchase() {
        // 10000 - 500 = 9500 * 1.03 = 9785
        XCTAssertEqual(calculatePurchaseTotal(price: 10000, userTier: "standard", isFirstTimePurchase: true), 9785)
    }

    func testStandardTier_RepeatPurchase() {
        // 10000 * 1.03 = 10300
        XCTAssertEqual(calculatePurchaseTotal(price: 10000, userTier: "standard", isFirstTimePurchase: false), 10300)
    }

    func testInvalidTier_FirstTimePurchase() {
        // 10000 - 500 = 9500 * 1.03 = 9785
        XCTAssertEqual(calculatePurchaseTotal(price: 10000, userTier: "invalid", isFirstTimePurchase: true), 9785)
    }

    func testInvalidTier_RepeatPurchase() {
        // 10000 * 1.03 = 10300
        XCTAssertEqual(calculatePurchaseTotal(price: 10000, userTier: "bronze", isFirstTimePurchase: false), 10300)
    }

    func testZeroPrice() {
        // (0 - 500) * 1.03 = -515
        XCTAssertEqual(calculatePurchaseTotal(price: 0, userTier: "gold", isFirstTimePurchase: true), -515)
        // 0 * 1.03 = 0
        XCTAssertEqual(calculatePurchaseTotal(price: 0, userTier: "standard", isFirstTimePurchase: false), 0)
    }

    func testNegativePrice() {
        // (-100 * 0.8 - 500) * 1.03 = -597.4
        XCTAssertEqual(calculatePurchaseTotal(price: -100, userTier: "gold", isFirstTimePurchase: true), -597.4)
        // -100 * 1.03 = -103
        XCTAssertEqual(calculatePurchaseTotal(price: -100, userTier: "standard", isFirstTimePurchase: false), -103)
    }

    func testLargePrice() {
        // (1_000_000 * 0.8 - 500) * 1.03 = 823485
        XCTAssertEqual(calculatePurchaseTotal(price: 1_000_000, userTier: "gold", isFirstTimePurchase: true), 823485)
    }

    func testAllCombinations() {
        let testCases: [(price: Double, tier: String, isFirst: Bool, expected: Double)] = [
            // Gold
            (1000, "gold", true, (1000 * 0.8 - 500) * 1.03),
            (1000, "gold", false, (1000 * 0.8) * 1.03),
            // Silver
            (1000, "silver", true, (1000 * 0.9 - 500) * 1.03),
            (1000, "silver", false, (1000 * 0.9) * 1.03),
            // Standard
            (1000, "standard", true, (1000 - 500) * 1.03),
            (1000, "standard", false, 1000 * 1.03),
        ]

        for testCase in testCases {
            XCTAssertEqual(calculatePurchaseTotal(price: testCase.price, userTier: testCase.tier, isFirstTimePurchase: testCase.isFirst), testCase.expected, accuracy: 0.001)
        }
    }

    static var allTests = [
        ("testGoldTier_FirstTimePurchase", testGoldTier_FirstTimePurchase),
        ("testGoldTier_RepeatPurchase", testGoldTier_RepeatPurchase),
        ("testSilverTier_FirstTimePurchase", testSilverTier_FirstTimePurchase),
        ("testSilverTier_RepeatPurchase", testSilverTier_RepeatPurchase),
        ("testStandardTier_FirstTimePurchase", testStandardTier_FirstTimePurchase),
        ("testStandardTier_RepeatPurchase", testStandardTier_RepeatPurchase),
        ("testInvalidTier_FirstTimePurchase", testInvalidTier_FirstTimePurchase),
        ("testInvalidTier_RepeatPurchase", testInvalidTier_RepeatPurchase),
        ("testZeroPrice", testZeroPrice),
        ("testNegativePrice", testNegativePrice),
        ("testLargePrice", testLargePrice),
        ("testAllCombinations", testAllCombinations),
    ]
}
