# Part C - A/B Testing

# C1 - Describe the Test Results

# Q23 - Load data and calculate conversion rates

ab <- read.csv('GW2_FreshMart_ABTest.csv')

pA <- ab$Loyalty_Signups[1] / ab$Visitors_n[1]

pB <- ab$Loyalty_Signups[2] / ab$Visitors_n[2]

pA
pB


# Q24 - Bar chart

rates <- c(pA, pB) * 100

bars <- barplot(rates,
                names.arg = c("Group A", "Group B"),
                col = c("blue", "orange"),
                main = "Loyalty Sign-up Conversion Rates",
                xlab = "Checkout Version",
                ylab = "Conversion Rate (%)",
                ylim = c(0, 25))

text(bars, rates, labels = paste0(rates, "%"), pos = 3)


# Q25 - Absolute lift

lift <- (pB - pA) * 100
lift


# Q26 - Additional sign-ups per week

additional_signups <- (pB - pA) * 10000
additional_signups


# C2 - Two-Proportion Z-Test

# Q27 - Hypotheses

# H0: pA = pB
# H1: pA != pB


# Q28 - Pooled proportion

p_pool <- sum(ab$Loyalty_Signups) / sum(ab$Visitors_n)

p_pool


# Q29 - Standard error

SE <- sqrt(p_pool * (1 - p_pool) * (1/ab$Visitors_n[1] + 1/ab$Visitors_n[2]))

SE


# Q30 - Z-statistic

z <- (pB - pA) / SE


# Q31 - Two-tailed p-value

p_val <- 2 * (1 - pnorm(abs(z)))

cat('z =', round(z,4), '  p-value =', round(p_val,6))


# Q32 - Statistical conclusion

# Since p-value (0.0075) < 0.05, reject H0.
# The new checkout has a statistically significantly
# higher loyalty sign-up rate than the old checkout.


# C3 - Business Interpretation and Revenue Impact

# Q34 - Projected annual revenue uplift

revenue_uplift <- additional_signups * 45

revenue_uplift