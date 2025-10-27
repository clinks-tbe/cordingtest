/**
 * 商品価格とユーザー種別から最終的な支払い金額を計算する。
 *
 * @param {number} price 商品価格
 * @param {string} userType ユーザー種別 ('GOLD_MEMBER', 'NORMAL')
 * @returns {number} 最終的な支払い金額
 */
function calculateFinalPrice(price, userType) {
    var discountedPrice;
    if (userType === 'GOLD_MEMBER') {
        // ゴールド会員は20%割引
        discountedPrice = price * 0.8;
    } else {
        // それ以外の会員は割引なし
        discountedPrice = price;
    }

    // 手数料300円と消費税10%を上乗せして最終金額を計算
    var finalAmount = (discountedPrice + 300) * 1.1;

    return finalAmount;
}

module.exports = calculateFinalPrice;