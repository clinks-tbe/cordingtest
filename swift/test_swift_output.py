#!/usr/bin/env python3
"""
Swift calculatePurchaseTotal 関数の出力検証プログラム
Swiftコードから値を抽出して期待値と比較
"""

import re
from dataclasses import dataclass
from typing import List, Optional, Dict


@dataclass
class TestCase:
    """テストケース"""
    name: str
    price: float
    user_tier: str
    is_first_time: bool
    expected: float


class SwiftCodeAnalyzer:
    """Swiftコード解析クラス"""
    
    def __init__(self, swift_code: str):
        self.swift_code = swift_code
        
    def extract_values(self) -> Dict[str, Optional[float]]:
        """
        コード内の実際の値を抽出
        """
        values = {
            "gold_discount": None,
            "silver_discount": None,
            "first_time_discount": None,
            "processing_fee": None,
        }
        
        # ゴールド割引（userTier == "gold" の条件文の中を探す）
        gold_pattern = r'userTier\s*==\s*["\']gold["\']\s*\{[^}]*total\s*=\s*total\s*\*\s*([\d.]+)'
        gold_match = re.search(gold_pattern, self.swift_code)
        if gold_match:
            values["gold_discount"] = float(gold_match.group(1))
        
        # シルバー割引（userTier == "silver" の条件文の中を探す）
        silver_pattern = r'userTier\s*==\s*["\']silver["\']\s*\{[^}]*total\s*=\s*total\s*\*\s*([\d.]+)'
        silver_match = re.search(silver_pattern, self.swift_code)
        if silver_match:
            values["silver_discount"] = float(silver_match.group(1))
        
        # 初回購入割引（isFirstTimePurchase の条件文の中を探す）
        first_pattern = r'isFirstTimePurchase[^{]*\{[^}]*total\s*=\s*total\s*-\s*([\d.]+)'
        first_match = re.search(first_pattern, self.swift_code)
        if first_match:
            values["first_time_discount"] = float(first_match.group(1))
        
        # 手数料（final で始まる変数の宣言を探す）
        fee_pattern = r'let\s+(final|result)\w*\s*=\s*total\s*\*\s*([\d.]+)'
        fee_match = re.search(fee_pattern, self.swift_code)
        if fee_match:
            values["processing_fee"] = float(fee_match.group(2))
        
        return values
    
    def calculate_expected(self, price: float, user_tier: str, is_first_time: bool, 
                          values: Dict[str, Optional[float]]) -> Optional[float]:
        """
        抽出した値を使って期待される結果を計算
        """
        # 値が不足している場合はNone
        if None in [values["gold_discount"], values["silver_discount"], 
                    values["first_time_discount"], values["processing_fee"]]:
            return None
        
        total = price
        
        # 会員ランク割引
        if user_tier == "gold":
            total = total * values["gold_discount"]
        elif user_tier == "silver":
            total = total * values["silver_discount"]
        
        # 初回購入割引
        if is_first_time:
            total = total - values["first_time_discount"]
        
        # 手数料
        final_total = total * values["processing_fee"]
        
        return final_total


def get_test_cases() -> List[TestCase]:
    """テストケース一覧"""
    return [
        TestCase("標準会員・通常購入", 10000, "standard", False, 10300.00),
        TestCase("ゴールド会員・通常購入", 10000, "gold", False, 8240.00),
        TestCase("シルバー会員・通常購入", 10000, "silver", False, 9270.00),
        TestCase("標準会員・初回購入", 10000, "standard", True, 9785.00),
        TestCase("ゴールド会員・初回購入", 10000, "gold", True, 7725.00),  # 修正: 7740 → 7725
        TestCase("シルバー会員・初回購入", 10000, "silver", True, 8755.00),  # 修正: 8785 → 8755
        TestCase("標準会員・低価格・初回", 1000, "standard", True, 515.00),
        TestCase("ゴールド会員・低価格・初回", 1000, "gold", True, 309.00),
        TestCase("標準会員・超低価格・初回", 400, "standard", True, -103.00),
        TestCase("標準会員・価格0円", 0, "standard", False, 0.00),
        TestCase("標準会員・価格0円・初回", 0, "standard", True, -515.00),
        TestCase("ゴールド会員・高額", 100000, "gold", False, 82400.00),
    ]


def main():
    """メイン処理"""
    print("=" * 70)
    print("Swift calculatePurchaseTotal 関数 - 出力検証")
    print("=" * 70)
    print()
    
    # Swiftファイルを読み込む
    swift_file = "swift/calculatePurchaseTotal.swift"
    try:
        with open(swift_file, 'r', encoding='utf-8') as f:
            swift_code = f.read()
    except FileNotFoundError:
        print(f"❌ ファイルが見つかりません: {swift_file}")
        return 1
    
    # コードから値を抽出
    analyzer = SwiftCodeAnalyzer(swift_code)
    values = analyzer.extract_values()
    
    print("📝 コードから抽出された値:")
    print("-" * 70)
    print(f"  ゴールド割引:     × {values['gold_discount']}")
    print(f"  シルバー割引:     × {values['silver_discount']}")
    print(f"  初回購入割引:     - {values['first_time_discount']}")
    print(f"  手数料:           × {values['processing_fee']}")
    print()
    
    print("📋 期待される値:")
    print("-" * 70)
    print(f"  ゴールド割引:     × 0.8")
    print(f"  シルバー割引:     × 0.9")
    print(f"  初回購入割引:     - 500")
    print(f"  手数料:           × 1.03")
    print()
    
    # 値の検証
    print("🔍 値の検証:")
    print("-" * 70)
    value_errors = []
    
    if values["gold_discount"] != 0.8:
        value_errors.append(f"  ❌ ゴールド割引: {values['gold_discount']} (期待値: 0.8)")
    else:
        print(f"  ✅ ゴールド割引: {values['gold_discount']}")
    
    if values["silver_discount"] != 0.9:
        value_errors.append(f"  ❌ シルバー割引: {values['silver_discount']} (期待値: 0.9)")
    else:
        print(f"  ✅ シルバー割引: {values['silver_discount']}")
    
    if values["first_time_discount"] != 500:
        value_errors.append(f"  ❌ 初回購入割引: {values['first_time_discount']} (期待値: 500)")
    else:
        print(f"  ✅ 初回購入割引: {values['first_time_discount']}")
    
    if values["processing_fee"] != 1.03:
        value_errors.append(f"  ❌ 手数料: {values['processing_fee']} (期待値: 1.03)")
    else:
        print(f"  ✅ 手数料: {values['processing_fee']}")
    
    if value_errors:
        print()
        for error in value_errors:
            print(error)
    
    print()
    
    # テストケースの実行
    print("=" * 70)
    print("🧪 テストケースの実行")
    print("=" * 70)
    print()
    
    test_cases = get_test_cases()
    passed = 0
    failed = 0
    
    for i, tc in enumerate(test_cases, 1):
        # コードの値を使って計算
        actual = analyzer.calculate_expected(tc.price, tc.user_tier, tc.is_first_time, values)
        
        if actual is None:
            print(f"⚠️  テスト {i}: {tc.name}")
            print(f"   入力: price={tc.price}, tier=\"{tc.user_tier}\", first={tc.is_first_time}")
            print(f"   値の抽出に失敗しました")
            print()
            failed += 1
            continue
        
        # 期待値と比較
        is_pass = abs(actual - tc.expected) < 0.01
        
        if is_pass:
            status = "✅ PASS"
            passed += 1
        else:
            status = "❌ FAIL"
            failed += 1
        
        print(f"{status} テスト {i}: {tc.name}")
        print(f"   入力: price={tc.price}, tier=\"{tc.user_tier}\", first={tc.is_first_time}")
        print(f"   期待値: {tc.expected:.2f} 円")
        
        if not is_pass:
            print(f"   実際:   {actual:.2f} 円")
            print(f"   差分:   {actual - tc.expected:.2f} 円")
        
        print()
    
    # 結果サマリー
    print("=" * 70)
    print(f"結果: {passed} passed, {failed} failed")
    print("=" * 70)
    
    if failed == 0:
        print("✅ すべてのテストが成功しました")
        return 0
    else:
        print(f"❌ {failed} 個のテストが失敗しました")
        return 1


if __name__ == "__main__":
    exit(main())