
class CheckoutCalculator {
    /**
     * デジタル商品の最終コストを計算する。
     *
     * @param basePrice 商品の基本価格
     * @param productCategory 商品カテゴリ ("BOOK", "SOFTWARE")
     * @param isPremiumUser プレミアム会員の場合は true
     * @return 最終的な支払いコスト
     */
    fun calculateFinalCost(basePrice: Double, productCategory: String, isPremiumUser: Boolean): Double {
        var cost = basePrice

        // プレミアム会員割引 (15%) を適用
        if (isPremiumUser == true) {
            cost = cost * 0.85
        }

        // カテゴリ別の追加料金を適用
        if (productCategory == "SOFTWARE") {
            // ソフトウェアにはサポート料金として500円が追加される
            cost = cost + 500
        }

        // 固定の取引手数料として100円を追加
        val finalCost = cost + 100

        return finalCost
    }
}
