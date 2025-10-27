<?php

namespace App;

class PointCalculator
{
    /**
     * 基本スコア、アクション種別、キャンペーン有無から最終ポイントを計算する。
     *
     * @param int    $score             基本スコア
     * @param string $type              アクション種別 ('quest', 'battle')
     * @param bool   $is_campaign_period キャンペーン期間中か否か
     * @return float 最終獲得ポイント
     */
    public function calculatePoints($score, $type, $is_campaign_period)
    {
        $total_point = $score;

        // アクション種別に応じてポイントを倍増させる
        if ($type == 'quest') {
            $total_point = $total_point * 1.5;
        } elseif ($type == 'battle') {
            $total_point = $total_point * 2.0;
        }

        // キャンペーン期間中ならボーナスポイントを加算
        if ($is_campaign_period == true) {
            $total_point = $total_point + 1000;
        }

        // 運営手数料として3%を差し引く
        $final_point = $total_point * 0.97;

        return $final_point;
    }
}