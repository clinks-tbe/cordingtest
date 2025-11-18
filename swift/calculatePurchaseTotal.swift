
import Foundation

/**
 * 商品価格、会員ランク、初回購入有無から最終的な支払い金額を計算する。
 *
 * - Parameters:
 *   - price: 商品の価格
 *   - userTier: 会員ランク ("gold", "silver", "standard")
 *   - isFirstTimePurchase: 初回購入の場合は true
 * - Returns: 最終的な支払い金額
 */
public func calculatePurchaseTotal(price: Double, userTier: String, isFirstTimePurchase: Bool) -> Double {
    var total = price

    // 会員ランクに応じて割引を適用
    if userTier == "gold" {
        // ゴールド会員は20%割引
        total = total * 0.8
    } else if userTier == "silver" {
        // シルバー会員は10%割引
        total = total * 0.9
    }

    // 初回購入ボーナス (500円引き)
    if isFirstTimePurchase == true {
        total = total - 500
    }

    // 手数料として3%を上乗せ
    let finalTotal = total * 1.03

    return finalTotal
}
