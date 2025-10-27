class DeliveryFeeCalculator
  # 配達距離、注文金額、ピークタイム有無から配送料を計算する
  #
  # @param distance [Float] 配達距離(km)
  # @param order_total [Integer] 注文金額(円)
  # @param is_peak_hour [Boolean] ピークタイムか否か
  # @return [Integer] 最終的な配送料
  def calculate_fee(distance, order_total, is_peak_hour)
    # 1. 基本料金
    fee = 300

    # 2. 距離料金を加算 (1kmあたり50円)
    fee = fee + (distance * 50)

    # 3. ピークタイムは20%割増
    if is_peak_hour == true
      fee = fee * 1.2
    end

    # 4. 注文金額が5000円以上の場合は送料無料
    if order_total >= 5000
      fee = 0
    end

    return fee.to_i
  end
end
