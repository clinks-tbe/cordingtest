import { calculateShippingFee } from '../src/calculateShippingFee';

describe('calculateShippingFee', () => {
  // プレミアム会員のテスト
  test('プレミアム会員でカート合計が5000円未満の場合、送料は300円になる', () => {
    expect(calculateShippingFee('premium', 4999)).toBe(300);
  });

  test('プレミアム会員でカート合計が5000円の場合、送料は0円になる', () => {
    expect(calculateShippingFee('premium', 5000)).toBe(0);
  });

  test('プレミアム会員でカート合計が5000円以上の場合、送料は0円になる', () => {
    expect(calculateShippingFee('premium', 5001)).toBe(0);
  });

  // 通常会員のテスト
  test('通常会員でカート合計が5000円未満の場合、送料は600円になる', () => {
    expect(calculateShippingFee('regular', 4999)).toBe(600);
  });

  test('通常会員でカート合計が5000円の場合、送料は0円になる', () => {
    expect(calculateShippingFee('regular', 5000)).toBe(0);
  });

  test('通常会員でカート合計が5000円以上の場合、送料は0円になる', () => {
    expect(calculateShippingFee('regular', 5001)).toBe(0);
  });

  // 不明なステータスのテスト
  test('不明なステータスでカート合計が5000円未満の場合、送料は600円になる', () => {
    expect(calculateShippingFee('unknown', 4999)).toBe(600);
  });

  test('不明なステータスでカート合計が5000円の場合、送料は0円になる', () => {
    expect(calculateShippingFee('unknown', 5000)).toBe(0);
  });
});
