package ch.klarclaim.shared.domain;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import java.math.BigDecimal;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

@Tag("unit")
class MoneyTest {

    @Test
    void creates_money_from_string_with_two_decimals() {
        String input = "33.33";

        Money result = Money.chf(input);

        assertThat(result.amount()).isEqualByComparingTo("33.33");
    }

    @Test
    void rejects_more_than_two_decimals() {
        String input = "33.333";

        assertThatThrownBy(() -> Money.chf(input)).isInstanceOf(IllegalArgumentException.class);
    }

    @Test
    void accepts_trailing_zeros_beyond_two_decimals() {
        Money withTrailingZero = Money.chf("33.330");

        assertThat(withTrailingZero).isEqualTo(Money.chf("33.33"));
    }

    @Test
    void rejects_fraction_of_rappen_even_with_trailing_zero() {
        String input = "33.3330";

        assertThatThrownBy(() -> Money.chf(input)).isInstanceOf(IllegalArgumentException.class);
    }

    @Test
    void amounts_with_different_scale_are_equal() {
        String oneDecimalInput = "1.0";
        String twoDecimalsInput = "1.00";

        Money oneDecimal = Money.chf(oneDecimalInput);
        Money twoDecimals = Money.chf(twoDecimalsInput);

        assertThat(oneDecimal).isEqualTo(twoDecimals);
    }

    @Test
    void adds_two_amounts() {
        Money payout = Money.chf("594.00");
        Money copay = Money.chf("66.00");
        Money result = payout.plus(copay);

        assertThat(result.amount()).isEqualTo("660.00");
    }

    @Test
    void subtracts_two_amounts() {
        Money bill = Money.chf("1200.00");
        Money deductiblePart = Money.chf("540.00");
        Money result = bill.minus(deductiblePart);

        assertThat(result.amount()).isEqualTo("660.00");
    }

    @ParameterizedTest(name = "{0} rounds to {1}")
    @CsvSource({
            "29.997, 30.00",
            "29.97, 29.95",
            "29.975, 30.00",
            "29.925, 29.95",
            "0.024, 0.00",
            "0.025, 0.05"
    })
    void rounds_to_five_rappen_half_up(String input, String expectedResult) {
        BigDecimal raw = new BigDecimal(input);
        Money result = Money.roundedChf(raw);

        assertThat(result).isEqualTo(Money.chf(expectedResult));
    }

    @Test
    void rejects_null() {
        assertThatThrownBy(() -> Money.chf(null)).isInstanceOf(NullPointerException.class);
    }
}
