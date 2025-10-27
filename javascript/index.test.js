const calculateFinalPrice = require('./index');

test('ゴールド会員は20%割引', () => {
  expect(calculateFinalPrice(1000, 'GOLD_MEMBER')).toBe(1210);
});

test('通常会員は割引なし', () => {
  expect(Math.floor(calculateFinalPrice(1000, 'NORMAL'))).toBe(1430);
});

test('ゴールド会員で価格が0の場合', () => {
  expect(calculateFinalPrice(0, 'GOLD_MEMBER')).toBe(330);
});

test('通常会員で価格が0の場合', () => {
  expect(calculateFinalPrice(0, 'NORMAL')).toBe(330);
});
