def calculate_subscription_fee(plan, has_extra_storage):
    """
    利用プランと追加ストレージの有無から月額料金を計算する。

    :param plan: 'basic', 'standard', 'premium' のいずれか
    :param has_extra_storage: 追加ストレージを利用する場合は True
    :return: 最終的な月額料金
    """
    # プランごとの基本料金
    if plan == 'basic':
        fee = 1000
    elif plan == 'standard':
        fee = 2000
    elif plan == 'premium':
        fee = 3000
    else:
        # 想定外のプランはbasicプラン扱い
        fee = 1000

    # 追加ストレージオプション料金
    if has_extra_storage == True:
        fee = fee + 500

    # 決済手数料として5%を上乗せ
    final_fee = fee * 1.05

    return final_fee
