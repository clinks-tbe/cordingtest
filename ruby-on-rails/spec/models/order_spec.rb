require 'rails_helper'

RSpec.describe Order, type: :model do
  let(:premium_user) { create(:user, status: 'premium') }
  let(:regular_user) { create(:user, status: 'regular') }

  describe '#calculate_total' do
    context 'for a premium user' do
      it 'applies a 10% discount to the subtotal' do
        order = create(:order, user: premium_user)
        create(:line_item, order: order, price: 1000, quantity: 2)
        create(:line_item, order: order, price: 500, quantity: 1)

        # Subtotal = (1000 * 2) + (500 * 1) = 2500
        # Discounted Subtotal = 2500 * 0.9 = 2250
        # Final Total = 2250 + 250 (fee) = 2500
        expect(order.calculate_total).to eq(2500)
      end
    end

    context 'for a regular user' do
      it 'does not apply a discount' do
        order = create(:order, user: regular_user)
        create(:line_item, order: order, price: 1000, quantity: 2)
        create(:line_item, order: order, price: 500, quantity: 1)

        # Subtotal = (1000 * 2) + (500 * 1) = 2500
        # Final Total = 2500 + 250 (fee) = 2750
        expect(order.calculate_total).to eq(2750)
      end
    end

    context 'for a guest order (no user)' do
      it 'calculates the total without a discount' do
        order = create(:order, user: nil)
        create(:line_item, order: order, price: 1000, quantity: 2)
        create(:line_item, order: order, price: 500, quantity: 1)

        # Subtotal = (1000 * 2) + (500 * 1) = 2500
        # Final Total = 2500 + 250 (fee) = 2750
        expect(order.calculate_total).to eq(2750)
      end
    end

    context 'with multiple line items' do
      it 'correctly calculates the subtotal' do
        order = create(:order, user: regular_user)
        create(:line_item, order: order, price: 100, quantity: 5)
        create(:line_item, order: order, price: 200, quantity: 3)

        # Subtotal = (100 * 5) + (200 * 3) = 1100
        # Final Total = 1100 + 250 (fee) = 1350
        expect(order.calculate_total).to eq(1350)
      end
    end

    context 'with no line items' do
      it 'returns only the fixed fee' do
        order = create(:order)
        # Final Total = 0 + 250 (fee) = 250
        expect(order.calculate_total).to eq(250)
      end
    end

    context 'with line items having zero price' do
      it 'does not add to the subtotal' do
        order = create(:order, user: regular_user)
        create(:line_item, order: order, price: 0, quantity: 10)

        # Subtotal = 0 * 10 = 0
        # Final Total = 0 + 250 (fee) = 250
        expect(order.calculate_total).to eq(250)
      end
    end
  end
end
