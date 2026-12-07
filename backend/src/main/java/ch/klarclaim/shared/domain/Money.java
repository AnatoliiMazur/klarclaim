package ch.klarclaim.shared.domain;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Objects;

public record Money(BigDecimal amount) {
    private static final BigDecimal FIVE_RAPPEN = new BigDecimal("0.05");

    public Money {
        Objects.requireNonNull(amount, "amount must not be null");
        // Trailing zeros do not count: "33.330" is 33.33 (spec 001, Decision 2).
        if (amount.stripTrailingZeros().scale() > 2) {
            throw new IllegalArgumentException("CHF amount must have at most 2 decimals: " + amount);
        }
        amount = amount.setScale(2);
    }

    public static Money chf(String input) {
        Objects.requireNonNull(input, "input must not be null");
        return new Money(new BigDecimal(input));
    }

    public static Money roundedChf(BigDecimal raw) {
        Objects.requireNonNull(raw, "raw amount must not be null");

        return new Money(raw.divide(FIVE_RAPPEN).setScale(0, RoundingMode.HALF_UP).multiply(FIVE_RAPPEN));
    }

    public Money plus(Money other) {
        return new Money(amount.add(other.amount()));
    }

    public Money minus(Money other) {
        return new Money(amount.subtract(other.amount()));
    }
}
