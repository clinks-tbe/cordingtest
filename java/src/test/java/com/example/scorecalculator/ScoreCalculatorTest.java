package com.example.scorecalculator;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class ScoreCalculatorTest {

    private final ScoreCalculator calculator = new ScoreCalculator();

    @Test
    void testTutorialWithImages() {
        assertEquals(180, calculator.calculateScore(100, true, "TUTORIAL"));
    }

    @Test
    void testTutorialWithoutImages() {
        assertEquals(150, calculator.calculateScore(100, false, "TUTORIAL"));
    }

    @Test
    void testNewsWithImages() {
        assertEquals(130, calculator.calculateScore(100, true, "NEWS"));
    }

    @Test
    void testNewsWithoutImages() {
        assertEquals(100, calculator.calculateScore(100, false, "NEWS"));
    }

    @Test
    void testOtherCategoryWithImages() {
        assertEquals(130, calculator.calculateScore(100, true, "OTHER"));
    }

    @Test
    void testOtherCategoryWithoutImages() {
        assertEquals(100, calculator.calculateScore(100, false, "OTHER"));
    }

    @Test
    void testWordCountBelowThreshold() {
        assertEquals(0, calculator.calculateScore(99, true, "TUTORIAL"));
    }

    @Test
    void testWordCountAtThreshold() {
        assertEquals(180, calculator.calculateScore(100, true, "TUTORIAL"));
    }

    @Test
    void testWordCountAboveThreshold() {
        assertEquals(181.5, calculator.calculateScore(101, true, "TUTORIAL"));
    }

    @Test
    void testZeroWordCount() {
        assertEquals(0, calculator.calculateScore(0, true, "TUTORIAL"));
    }

    @Test
    void testNegativeWordCount() {
        assertEquals(0, calculator.calculateScore(-1, true, "TUTORIAL"));
    }
}
