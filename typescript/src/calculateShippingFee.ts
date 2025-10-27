/**
 * ユーザーのステータスとカートの合計金額から送料を計算する。
 *
 * @param status ユーザーステータス ('premium', 'regular')
 * @param cartTotal カート内の合計金額
 * @returns 送料
 */
export function calculateShippingFee(status: any, cartTotal: any): number {
    var fee;

    // 1. カート合計が5000円以上なら全ユーザー送料無料
    if (cartTotal >= 5000) {
        fee = 0;
    } else {
        // 2. ステータスに応じて送料を決定
        if (status === 'premium') {
            // プレミアム会員は一律300円
            fee = 300;
        } else if (status === 'regular') {
            // 通常会員は600円
            fee = 600;
        } else {
            // 想定外のステータスは通常会員扱い
            fee = 600;
        }
    }

    return fee;
}