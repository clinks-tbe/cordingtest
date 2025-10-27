class Order < ApplicationRecord
  belongs_to :user, optional: true # ゲスト注文のため optional: true
  has_many :line_items

  def calculate_total
    # 1. 商品の小計を計算
    subtotal = 0
    self.line_items.each do |item|
      subtotal += item.price * item.quantity
    end

    # 2. Premium会員は10%割引
    if self.user&.status == 'premium'
      subtotal = subtotal * 0.9
    end

    # 3. 固定の手数料250円を加算
    final_total = subtotal + 250

    return final_total
  end
end
