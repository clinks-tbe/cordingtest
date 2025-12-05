
import org.junit.jupiter.api.Test
import kotlin.test.assertEquals

class CheckoutCalculatorTest {

    private val calculator = CheckoutCalculator()

    @Test
    fun `test premium user with BOOK category`() {
        // (1000 * 0.85) + 100 = 950
        assertEquals(950.0, calculator.calculateFinalCost(1000.0, "BOOK", true))
    }

    @Test
    fun `test premium user with SOFTWARE category`() {
        // (1000 * 0.85) + 500 + 100 = 1450
        assertEquals(1450.0, calculator.calculateFinalCost(1000.0, "SOFTWARE", true))
    }

    @Test
    fun `test non-premium user with BOOK category`() {
        // 1000 + 100 = 1100
        assertEquals(1100.0, calculator.calculateFinalCost(1000.0, "BOOK", false))
    }

    @Test
    fun `test non-premium user with SOFTWARE category`() {
        // 1000 + 500 + 100 = 1600
        assertEquals(1600.0, calculator.calculateFinalCost(1000.0, "SOFTWARE", false))
    }

    @Test
    fun `test invalid product category`() {
        // 1000 + 100 = 1100
        assertEquals(1100.0, calculator.calculateFinalCost(1000.0, "GAMES", false))
    }

    @Test
    fun `test with zero base price`() {
        // 0 + 500 + 100 = 600
        assertEquals(600.0, calculator.calculateFinalCost(0.0, "SOFTWARE", false))
        // (0 * 0.85) + 100 = 100
        assertEquals(100.0, calculator.calculateFinalCost(0.0, "BOOK", true))
    }

    @Test
    fun `test with negative base price`() {
        // -100 + 100 = 0
        assertEquals(0.0, calculator.calculateFinalCost(-100.0, "BOOK", false))
        // (-100 * 0.85) + 500 + 100 = 515
        assertEquals(515.0, calculator.calculateFinalCost(-100.0, "SOFTWARE", true))
    }

    @Test
    fun `test with large base price`() {
        // (1_000_000 * 0.85) + 500 + 100 = 850600
        assertEquals(850600.0, calculator.calculateFinalCost(1_000_000.0, "SOFTWARE", true))
    }
}
