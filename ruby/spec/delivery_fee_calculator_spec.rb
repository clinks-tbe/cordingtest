require 'rspec'
require_relative '../lib/delivery_fee_calculator'

RSpec.describe DeliveryFeeCalculator do
  let(:calculator) { DeliveryFeeCalculator.new }

  describe '#calculate_fee' do
    context 'when it is not a peak hour' do
      let(:is_peak_hour) { false }

      it 'calculates the fee for a short distance' do
        expect(calculator.calculate_fee(1.0, 1000, is_peak_hour)).to eq(350)
      end

      it 'calculates the fee for a long distance' do
        expect(calculator.calculate_fee(20.0, 1000, is_peak_hour)).to eq(1300)
      end

      it 'returns 0 for orders over 5000 yen' do
        expect(calculator.calculate_fee(10.0, 5000, is_peak_hour)).to eq(0)
      end

      it 'calculates the fee for 0 distance' do
        expect(calculator.calculate_fee(0.0, 3000, is_peak_hour)).to eq(300)
      end
    end

    context 'when it is a peak hour' do
      let(:is_peak_hour) { true }

      it 'applies a 20% surcharge' do
        expect(calculator.calculate_fee(10.0, 3000, is_peak_hour)).to eq(960)
      end

      it 'returns 0 for orders over 5000 yen' do
        expect(calculator.calculate_fee(10.0, 5000, is_peak_hour)).to eq(0)
      end

      it 'calculates the fee for a short distance' do
        expect(calculator.calculate_fee(1.0, 1000, is_peak_hour)).to eq(420)
      end

      it 'calculates the fee for a long distance' do
        expect(calculator.calculate_fee(20.0, 1000, is_peak_hour)).to eq(1560)
      end
    end

    context 'with edge cases' do
      it 'handles an order of exactly 5000 yen' do
        expect(calculator.calculate_fee(5.0, 5000, false)).to eq(0)
        expect(calculator.calculate_fee(5.0, 5000, true)).to eq(0)
      end

      it 'handles an order just below 5000 yen' do
        expect(calculator.calculate_fee(5.0, 4999, false)).to eq(550)
        expect(calculator.calculate_fee(5.0, 4999, true)).to eq(660)
      end

      it 'handles 0 distance' do
        expect(calculator.calculate_fee(0.0, 1000, false)).to eq(300)
        expect(calculator.calculate_fee(0.0, 1000, true)).to eq(360)
      end
    end
  end
end
