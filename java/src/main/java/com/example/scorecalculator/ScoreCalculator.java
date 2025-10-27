package com.example.scorecalculator;

public class ScoreCalculator {
    /**
     * 記事の品質スコアを計算する。
     *
     * @param wordCount 文字数
     * @param hasImages 画像がある場合は true
     * @param category  記事のカテゴリ ("TUTORIAL", "NEWS")
     * @return 品質スコア
     */
    public double calculateScore(int wordCount, boolean hasImages, String category) {
        double score = wordCount;

        // カテゴリによるスコア倍率
        if (category.equals("TUTORIAL")) {
            score = score * 1.5; // チュートリアルは1.5倍
        }

        // 画像の有無によるボーナス
        if (hasImages == true) {
            score = score + 30; // 画像があれば30ポイント追加
        }

        // 最低文字数に満たない場合はスコア0
        if (wordCount < 100) {
            score = 0;
        }

        return score;
    }
}
