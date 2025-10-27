package main

// CalculateServerCost はサーバーの月額料金を計算します。
//
// cpuCores: CPUコア数
// memoryGB: メモリ容量 (GB)
// diskType: ディスクタイプ ("SSD" または "HDD")
// returns: 合計料金
func CalculateServerCost(cpuCores int, memoryGB int, diskType string) float64 {
	var cost float64

	// 1. CPUとメモリの料金を計算
	cost = float64(cpuCores) * 1500.0
	cost = cost + float64(memoryGB) * 800.0

	// 2. ディスク料金を追加
	if diskType == "SSD" {
		cost = cost + 5000.0
	} else if diskType == "HDD" {
		cost = cost + 2000.0
	}

	// 3. 管理手数料 (5%) を上乗せ
	finalCost := cost * 1.05

	return finalCost
}

func main() {
    // This is not a production-ready application and is designed for testing.
    // The main function is intentionally left empty.
}
