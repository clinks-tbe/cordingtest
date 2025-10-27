<?php

namespace Tests;

use App\PointCalculator;
use PHPUnit\Framework\TestCase;

class PointCalculatorTest extends TestCase
{
    private $calculator;

    protected function setUp(): void
    {
        $this->calculator = new PointCalculator();
    }

    public function testCalculatePointsForQuestNoCampaign()
    {
        $this->assertEquals(100 * 1.5 * 0.97, $this->calculator->calculatePoints(100, 'quest', false));
    }

    public function testCalculatePointsForBattleNoCampaign()
    {
        $this->assertEquals(100 * 2.0 * 0.97, $this->calculator->calculatePoints(100, 'battle', false));
    }

    public function testCalculatePointsForQuestWithCampaign()
    {
        $this->assertEquals((100 * 1.5 + 1000) * 0.97, $this->calculator->calculatePoints(100, 'quest', true));
    }

    public function testCalculatePointsForBattleWithCampaign()
    {
        $this->assertEquals((100 * 2.0 + 1000) * 0.97, $this->calculator->calculatePoints(100, 'battle', true));
    }

    public function testCalculatePointsForOtherTypeNoCampaign()
    {
        $this->assertEquals(100 * 0.97, $this->calculator->calculatePoints(100, 'other', false));
    }

    public function testCalculatePointsForOtherTypeWithCampaign()
    {
        $this->assertEquals((100 + 1000) * 0.97, $this->calculator->calculatePoints(100, 'other', true));
    }

    public function testCalculatePointsWithZeroScore()
    {
        $this->assertEquals(0, $this->calculator->calculatePoints(0, 'quest', false));
        $this->assertEquals(1000 * 0.97, $this->calculator->calculatePoints(0, 'battle', true));
    }

    public function testCalculatePointsWithNegativeScore()
    {
        $this->assertEquals(-100 * 1.5 * 0.97, $this->calculator->calculatePoints(-100, 'quest', false));
        $this->assertEquals((-100 * 2.0 + 1000) * 0.97, $this->calculator->calculatePoints(-100, 'battle', true));
    }
}
