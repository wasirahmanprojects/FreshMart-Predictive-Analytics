# FreshMart | Retail Predictive Analytics

**Python | R | Microsoft Excel | Statistical Analysis | Predictive Analytics**

## Project Overview

This academic group project was completed during Semester 1 of the Applied Data Analytics & Visualization graduate certificate program at Sheridan College.

The project applies statistical analysis, predictive analytics, revenue forecasting, and hypothesis testing to a fictional Ontario grocery chain, FreshMart, to support data-driven business decision-making.

The analysis combines three analytical tools — Excel, Python, and R — to evaluate customer behaviour, historical revenue performance, and the effectiveness of a new loyalty checkout system.

## Business Objectives

- Analyze historical retail revenue trends.
- Forecast future monthly revenue using linear regression.
- Evaluate customer spending and purchasing behaviour.
- Analyze customer complaint frequency.
- Evaluate the effectiveness of a new loyalty checkout system through A/B testing.
- Estimate the potential financial impact of business decisions.
- Develop data-driven recommendations for management.

## Tools & Technologies

| Tool | Application |
|---|---|
| Microsoft Excel | Probability distributions and statistical calculations |
| Python | Revenue forecasting, statistical analysis, and visualization |
| R | A/B testing and statistical hypothesis testing |
| Jupyter Notebook | Python development and analytical reporting |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| SciPy | Linear regression and statistical analysis |

## Key Findings

| Metric | Result |
|---|---:|
| Historical revenue data | 24 months |
| Regression model R-squared | 0.926 |
| Estimated monthly revenue trend | +$5,260 |
| A/B testing sample size | 2,400 customers |
| Original checkout conversion rate | 14% |
| New checkout conversion rate | 18% |
| Absolute conversion improvement | 4 percentage points |
| Relative conversion improvement | 28.6% |
| A/B test p-value | 0.0075 |
| Additional sign-ups per 10,000 visitors | 400 |
| Projected annual revenue uplift per 10,000 visitors | $18,000 |

---

## Part A — Probability Distributions (Excel)

Microsoft Excel was used to apply normal, binomial, and Poisson probability distributions to different retail business scenarios.

### A1. Normal Distribution — Customer Basket Value

Customer spending was analyzed using a normal distribution with a mean basket value of $62 and a standard deviation of $14.

**Key findings:**

- 19.6% of customers spend less than $50.
- 9.9% of customers spend more than $80.
- 70.5% of customers spend between $50 and $80.
- The 90th percentile basket value is approximately $79.94.

![Normal Distribution](images/A1_normal.png)

**Business application:** Understanding customer spending patterns can support customer segmentation, promotional strategies, and revenue planning.

### A2. Binomial Distribution — Premium Item Purchases

A binomial distribution was applied to a scenario involving 50 customers per hour, each with a 22% probability of purchasing at least one premium item.

**Key findings:**

- Expected number of premium-item customers: 11.
- Standard deviation: 2.93.
- Probability of at least 15 customers purchasing premium items: 11.8%.

![Binomial Distribution](images/A2_Binomial.png)

**Business application:** Estimating premium product demand can support inventory planning, merchandising, and promotional decisions.

### A3. Poisson Distribution — Customer Complaints

A Poisson distribution was used to analyze customer complaint frequency, based on an average of eight complaints per week.

**Key findings:**

- Probability of exactly eight weekly complaints: 14.0%.
- Probability of at least 12 weekly complaints: 11.2%.
- Expected daily complaint frequency: approximately 1.14.

![Poisson Distribution](images/A3_Poisson.png)

**Business application:** Understanding complaint frequency can support customer service staffing and operational resource allocation.

---

## Part B — Predictive Analytics & Revenue Forecasting (Python)

Python was used to analyze 24 months of historical revenue data covering January 2023 through December 2024.

The analysis included time-series visualization, moving averages, linear regression, revenue forecasting, and confidence interval estimation.

### B1. Historical Revenue Trends & Moving Average

A three-month moving average was calculated to smooth short-term revenue fluctuations and identify underlying revenue trends.

![Historical Revenue Trends](images/B1_revenue_MA.png)

The visualization demonstrates an overall upward revenue trend, with fluctuations in monthly performance.

### B2. Linear Regression & Revenue Forecasting

A linear regression model was developed to estimate future monthly revenue based on historical performance.

![Revenue Forecasting](images/B2_trend_forecast.png)

#### Regression Model Results

| Metric | Result |
|---|---:|
| Slope | 5.26 |
| Intercept | 319.99 |
| R-squared | 0.926 |
| Estimated monthly revenue trend | +$5,260 |

**Forecasting equation:**

```text
y = 319.99 + 5.26 × t
```

Where:

- y represents estimated monthly revenue in thousands of dollars.
- t represents the month number.

The R-squared value of 0.926 indicates that approximately 92.6% of the variation in historical monthly revenue is explained by the fitted linear trend.

#### Revenue Forecast

| Forecast Period | Projected Revenue |
|---|---:|
| January 2025 | $451,600 |
| February 2025 | $456,900 |
| March 2025 | $462,100 |

![Regression Results](images/B2_results.png)

**Business application:** Revenue forecasting can support budgeting, financial planning, inventory management, and operational decision-making.

### B3. Confidence Interval Analysis

An approximate 95% confidence interval was calculated using the most recent 12 months of revenue data.

| Statistical Measure | Result |
|---|---:|
| Sample size | 12 months |
| Sample mean | $413,800 |
| Sample standard deviation | $27,700 |
| Standard error | $7,980 |
| Lower confidence limit | $398,100 |
| Upper confidence limit | $429,400 |
| Required sample size for a $5,000 margin of error | 118 months |

![Confidence Interval Analysis](images/B3_results.png)

The confidence interval provides an estimate of the underlying mean monthly revenue under the assumptions of the statistical method used.

**Business application:** Confidence intervals help communicate uncertainty and support more informed financial planning.

---

## Part C — A/B Testing & Hypothesis Testing (R)

R was used to evaluate whether a new loyalty checkout system improved customer sign-up rates compared with the original checkout system.

The analysis included 2,400 customer observations divided equally between two groups.

### C1. Conversion Rate Analysis

| Metric | Group A — Original | Group B — New |
|---|---:|---:|
| Number of visitors | 1,200 | 1,200 |
| Loyalty sign-ups | 168 | 216 |
| Conversion rate | 14% | 18% |

**Conversion improvement:**

- Absolute improvement: 4 percentage points.
- Relative improvement: 28.6%.
- Estimated additional sign-ups per 10,000 visitors: 400.

![Conversion Rate Analysis](images/C1_results.png)

### C2. Statistical Hypothesis Testing

A two-proportion z-test was conducted to determine whether the difference in conversion rates was statistically significant.

**Hypotheses:**

- H0: There is no difference between the two checkout conversion rates.
- H1: There is a difference between the two checkout conversion rates.

| Statistical Measure | Result |
|---|---:|
| Significance level | 0.05 |
| Pooled proportion | 0.16 |
| Standard error | 0.01497 |
| Z-statistic | 2.673 |
| Two-tailed p-value | 0.0075 |
| Statistical decision | Reject H0 |

![Hypothesis Testing](images/C2_ztest.png)

Since the p-value is below the 5% significance level, the difference in loyalty sign-up rates is statistically significant under the assumptions of the test.

The new checkout system demonstrated a higher conversion rate than the original checkout system.

### C3. Projected Revenue Impact

The financial impact of the improved conversion rate was estimated using the assumption that loyalty program members spend an additional $45 annually.

| Metric | Result |
|---|---:|
| Additional sign-ups per 10,000 visitors | 400 |
| Additional annual spending per loyalty member | $45 |
| Projected annual revenue uplift | $18,000 |

**Revenue uplift calculation:**

```text
400 × $45 = $18,000
```

![Revenue Uplift Calculation](images/C3_uplift.png)

### A/B Testing Summary

![AB Testing Summary](images/C_summary.png)

**Business application:** A/B testing enables organizations to evaluate the effectiveness of business changes using statistical evidence rather than assumptions alone.

---

## Business Recommendations

Based on the analytical findings, the following recommendations were developed:

### Revenue Planning

- Use historical revenue trends to support budgeting and financial planning.
- Monitor actual revenue against forecasted values.
- Update forecasting models as additional data becomes available.

### Inventory & Customer Behaviour

- Use probability distributions to estimate premium product demand.
- Apply customer spending analysis to promotional strategies.
- Incorporate demand estimates into inventory planning.

### Customer Service

- Use complaint frequency analysis to support staffing decisions.
- Monitor customer complaint patterns and investigate unusual increases.

### Loyalty Checkout System

- Implement the new loyalty checkout system gradually.
- Monitor conversion rates following implementation.
- Evaluate implementation and operational costs.
- Assess whether the projected revenue uplift justifies the investment.
- Expand implementation across stores if the results remain favourable.

---

## Project Limitations

- The analysis is based on an educational business case study.
- Revenue forecasting uses only 24 months of historical data.
- The linear regression model does not explicitly model seasonality or external economic factors.
- R-squared measures historical model fit rather than future forecasting accuracy.
- The confidence interval uses a normal approximation with a relatively small sample.
- Monthly revenue observations may exhibit time-series dependence.
- Projected revenue uplift assumes the observed conversion improvement remains consistent and additional loyalty members spend $45 more annually.
- Implementation costs are not deducted from the projected revenue uplift.

---

## Project Files

| File | Description |
|---|---|
| [FreshMart_Distributions.xlsx](FreshMart_Distributions.xlsx) | Excel probability distribution analysis |
| [FreshMart_Forecasting.ipynb](FreshMart_Forecasting.ipynb) | Python revenue forecasting and visualization |
| [FreshMart_ABTest.R](FreshMart_ABTest.R) | R statistical analysis and hypothesis testing |
| [Group Report.pdf](Group%20Report.pdf) | Complete analytical project report |
| [GW2_FreshMart_SalesData.csv](GW2_FreshMart_SalesData.csv) | Historical monthly revenue dataset |
| [GW2_FreshMart_ABTest.csv](GW2_FreshMart_ABTest.csv) | Loyalty checkout A/B testing dataset |
| [GW2_FreshMart_Data.xlsx](GW2_FreshMart_Data.xlsx) | Supporting statistical data |
| [images/](images/) | Analytical visualizations and statistical results |

## Repository Structure

```text
FreshMart-Predictive-Analytics/
│
├── README.md
├── FreshMart_Distributions.xlsx
├── FreshMart_Forecasting.ipynb
├── FreshMart_ABTest.R
├── GW2_FreshMart_SalesData.csv
├── GW2_FreshMart_ABTest.csv
├── GW2_FreshMart_Data.xlsx
├── Group Report.pdf
│
└── images/
    ├── A1_normal.png
    ├── A2_Binomial.png
    ├── A3_Poisson.png
    ├── B1_revenue_MA.png
    ├── B2_results.png
    ├── B2_trend_forecast.png
    ├── B3_results.png
    ├── C_summary.png
    ├── C1_results.png
    ├── C2_ztest.png
    └── C3_uplift.png
```

## Skills Demonstrated

### Programming & Analytical Tools

- Python
- R
- Microsoft Excel
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- SciPy

### Statistical & Predictive Analytics

- Descriptive Statistics
- Normal Distribution
- Binomial Distribution
- Poisson Distribution
- Linear Regression
- Time-Series Analysis
- Moving Averages
- Revenue Forecasting
- Confidence Intervals
- Sample Size Estimation
- A/B Testing
- Hypothesis Testing
- Two-Proportion Z-Test
- Statistical Significance Testing

### Business Analytics

- Customer Behaviour Analysis
- Revenue Analysis
- Conversion Rate Analysis
- Financial Impact Estimation
- Data Visualization
- Analytical Reporting
- Business Recommendations
- Data-Driven Decision-Making

---

## Conclusion

This project demonstrates how statistical analysis and predictive analytics can be applied to retail business challenges using multiple analytical tools.

By combining Excel, Python, and R, the analysis identified historical revenue growth, generated future revenue forecasts, evaluated customer behaviour, and assessed the effectiveness of a new loyalty checkout system.

The A/B test identified a statistically significant improvement in conversion rates, with a potential annual revenue uplift of $18,000 per 10,000 visitors.

The project highlights the importance of combining technical analysis, statistical reasoning, business understanding, and effective communication to support informed decision-making.

## Academic Information

| Category | Details |
|---|---|
| Institution | Sheridan College |
| Program | Applied Data Analytics & Visualization |
| Course | Statistics and Predictive Analytics for Decision-Making |
| Semester | Fall 2026 — Semester 1 |
| Project Type | Academic Group Project |
| Completion Date | December 2026 |

## Disclaimer

This project was completed for academic purposes using an educational business case study. All financial projections represent estimated business opportunities rather than actual realized revenue.
