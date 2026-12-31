
# FreshMart | Retail Predictive Analytics

## Project Overview

An academic project completed during Semester 1 of the Applied Data Analytics & Visualization graduate certificate program at Sheridan College.

This project applies statistical analysis, predictive analytics, revenue forecasting, and hypothesis testing to a fictional Ontario grocery chain to support data-driven business decision-making.

Although originally assigned as a group project, all analytical work, programming, statistical calculations, visualizations, business interpretations, and report preparation were completed independently by me.

## Tools & Technologies

- Python
- R
- Microsoft Excel
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- SciPy

## Business Objectives

- Analyze historical retail revenue trends.
- Forecast future monthly revenue.
- Identify customer spending and purchasing patterns.
- Estimate demand for premium products.
- Analyze customer complaint frequency.
- Evaluate the effectiveness of a new loyalty checkout system.
- Estimate the potential financial impact of business decisions.
- Provide data-driven recommendations to management.

## Key Findings

| Metric | Result |
|---|---|
| Historical Revenue Analyzed | January 2023 – December 2024 |
| Monthly Revenue Growth | Approximately $5,260 per month |
| Regression R² | 0.926 |
| Forecasted March 2025 Revenue | $462,100 |
| Customers Spending Between $50 and $80 | 70.5% (model estimate) |
| Old Checkout Conversion Rate | 14% |
| New Checkout Conversion Rate | 18% |
| Absolute Conversion Lift | 4 percentage points |
| Relative Conversion Lift | 28.6% |
| A/B Test Sample Size | 2,400 visitors |
| A/B Test P-value | 0.0075 |
| Additional Loyalty Sign-ups | 400 per 10,000 visitors |
| Projected Annual Revenue Uplift | $18,000 per 10,000 visitors |

## Part A: Probability Distributions — Microsoft Excel

Probability distributions were applied to analyze customer spending, premium-item purchases, and customer complaints.

### A1. Normal Distribution — Customer Basket Value

- Mean basket value: $62
- Standard deviation: $14
- Probability of spending below $50: 19.6%
- Probability of spending above $80: 9.9%
- Probability of spending between $50 and $80: 70.5%
- 90th percentile basket value: $79.94

**Business Insight:** Promotions, product bundles, and pricing strategies can be designed around the $50–$80 spending range, where most customer transactions are expected to fall.

![Normal Distribution Analysis](images/A1_normal.png)

### A2. Binomial Distribution — Premium Item Purchases

- Customers per hour: 50
- Probability of purchasing a premium item: 22%
- Expected premium-item buyers per hour: 11
- Standard deviation: 2.93
- Probability of at least 15 premium-item buyers: 11.8%

**Business Insight:** Premium-product inventory can be planned using expected demand and the probability of higher-than-average purchasing activity.

![Binomial Distribution Analysis](images/A2_Binomial.png)

### A3. Poisson Distribution — Customer Complaints

- Average weekly complaints: 8
- Probability of exactly 8 weekly complaints: 14.0%
- Probability of 12 or more weekly complaints: 11.2%
- Expected daily complaints: 1.14

**Business Insight:** Complaint frequency can be monitored against expected levels to identify potential operational and customer service issues.

![Poisson Distribution Analysis](images/A3_Poisson.png)

## Part B: Revenue Forecasting & Statistical Analysis — Python

Historical monthly revenue data covering 24 months was analyzed using Python to identify trends, estimate future revenue, and quantify statistical uncertainty.

### B1. Time Series Analysis

- Analyzed monthly revenue from January 2023 to December 2024.
- Applied a 3-month moving average to smooth short-term fluctuations.
- Identified a strong upward revenue trend.
- Identified potential year-end seasonal peaks.
- Visualized historical revenue using Matplotlib.

Monthly revenue increased from approximately $325,000 in January 2023 to $472,000 in December 2024.

![Monthly Revenue and Moving Average](images/B1_revenue_MA.png)

### B2. Linear Regression & Revenue Forecasting

A linear regression model was developed to forecast future monthly revenue.

**Forecasting Equation:**

```
Predicted Revenue ($000) = 319.99 + 5.26 × Month
```

| Model Metric | Result |
|---|---:|
| Slope | 5.26 |
| Intercept | 319.99 |
| R² | 0.926 |
| Estimated Monthly Revenue Growth | $5,260 |

The regression model explains approximately 92.6% of the historical variation in monthly revenue.

#### Revenue Forecast

| Forecast Period | Predicted Revenue |
|---|---:|
| January 2025 | $451,600 |
| February 2025 | $456,900 |
| March 2025 | $462,100 |

![Regression Model Results](images/B2_results.png)

![Revenue Trend and Forecast](images/B2_trend_forecast.png)

**Business Insight:** Revenue forecasts can support budgeting, inventory planning, staffing, and resource allocation.

### B3. Confidence Interval & Sample Size Estimation

Statistical analysis was performed on the most recent 12 months of revenue data.

| Statistical Measure | Result |
|---|---:|
| Sample Mean | $413,800 |
| Sample Standard Deviation | $27,700 |
| Standard Error | $7,980 |
| Approximate 95% Confidence Interval — Lower Bound | $398,100 |
| Approximate 95% Confidence Interval — Upper Bound | $429,400 |
| Estimated Required Sample Size for a $5,000 Margin of Error | 118 months |

The original analysis used a normal approximation to estimate the confidence interval and required sample size.

![Confidence Interval Results](images/B3_results.png)

## Part C: A/B Testing & Hypothesis Testing — R

A four-week A/B test was analyzed to determine whether a new checkout system improved customer loyalty sign-up rates.

### C1. Conversion Rate Analysis

| Metric | Group A — Old Checkout | Group B — New Checkout |
|---|---:|---:|
| Visitors | 1,200 | 1,200 |
| Loyalty Sign-ups | 168 | 216 |
| Conversion Rate | 14% | 18% |

- Absolute conversion lift: 4 percentage points
- Relative conversion lift: 28.6%
- Estimated additional sign-ups per 10,000 visitors: 400

![Conversion Rate Analysis](images/C1_results.png)

### C2. Two-Proportion Z-Test

A two-tailed, two-proportion Z-test was performed to determine whether the difference in conversion rates was statistically significant.

**Hypotheses:**

- H₀: There is no difference between the conversion rates of the two checkout systems.
- H₁: There is a difference between the conversion rates of the two checkout systems.

| Statistical Measure | Result |
|---|---:|
| Total Sample Size | 2,400 |
| Pooled Proportion | 0.16 |
| Standard Error | 0.01497 |
| Z-statistic | 2.673 |
| P-value | 0.0075 |
| Significance Level | 0.05 |
| Decision | Reject the Null Hypothesis |

The results provide statistically significant evidence that the new checkout system achieved a higher loyalty sign-up rate.

![Hypothesis Testing Results](images/C2_ztest.png)

### C3. Projected Business & Financial Impact

Based on the observed conversion rate improvement:

- Additional loyalty sign-ups per 10,000 visitors: 400
- Assumed additional annual spending per loyalty member: $45
- Projected annual revenue uplift per 10,000 visitors: $18,000

```
Projected Revenue Uplift = 400 × $45
                         = $18,000
```

This represents a projected revenue opportunity rather than realized revenue or net profit.

![Projected Revenue Uplift](images/C3_uplift.png)

### A/B Test Summary

![A/B Testing Summary](images/C_summary.png)

## Business Recommendations

Based on the analytical findings, the following recommendations were developed:

### Marketing & Promotions

- Target promotions toward customers within the $50–$80 spending range.
- Develop product bundles to encourage higher basket values.
- Monitor customer purchasing behavior to improve promotional strategies.

### Inventory Management

- Maintain sufficient inventory of premium products based on expected demand.
- Adjust inventory levels during periods of increased customer activity.
- Monitor purchasing patterns to improve inventory planning.

### Staffing & Resource Allocation

- Allocate additional staffing during potential peak seasonal periods.
- Use historical revenue trends and forecasts to support operational planning.
- Monitor customer complaints to identify service-related issues.

### Checkout System Implementation

- Implement the new checkout system through a phased rollout.
- Continuously monitor loyalty sign-up conversion rates.
- Evaluate implementation and operating costs.
- Conduct longer-term testing to confirm sustained improvements.

## Limitations & Future Improvements

- The analysis uses a fictional retail business case and academic datasets.
- The revenue forecasting model is based on only 24 months of historical data.
- Linear regression does not explicitly account for seasonality.
- A high R² indicates historical model fit, not guaranteed forecasting accuracy.
- Future forecasting models should be evaluated using time-based validation and error metrics such as MAE, RMSE, and MAPE.
- The confidence interval uses a normal approximation with a small sample. A t-based interval would generally be more appropriate if observations were independent.
- Revenue trends and potential autocorrelation may affect confidence interval and sample size estimates.
- The A/B test was conducted over four weeks, which may not capture long-term customer behavior.
- Projected revenue uplift assumes stable conversion rates and additional annual spending of $45 per new loyalty member.
- Implementation costs were not included in the projected revenue uplift.

Future improvements could include seasonal forecasting models, longer-term experimentation, additional data collection, and interactive business intelligence dashboards.

## Repository Structure

```
FreshMart-Predictive-Analytics/
│
├── README.md
├── FreshMart_ABTest.R
├── FreshMart_Distributions.xlsx
├── FreshMart_Forecasting.ipynb
├── GW2_FreshMart_ABTest.csv
├── GW2_FreshMart_Data.xlsx
├── GW2_FreshMart_SalesData.csv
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

## Project Files

| File | Description |
|---|---|
| [Python Notebook](FreshMart_Forecasting.ipynb) | Time series analysis, linear regression, revenue forecasting, and confidence intervals |
| [R Script](FreshMart_ABTest.R) | A/B testing, hypothesis testing, and revenue impact analysis |
| [Excel Analysis](FreshMart_Distributions.xlsx) | Normal, binomial, and Poisson probability distributions |
| [Sales Dataset](GW2_FreshMart_SalesData.csv) | Historical monthly revenue data |
| [A/B Test Dataset](GW2_FreshMart_ABTest.csv) | Checkout system experiment data |
| [Source Workbook](GW2_FreshMart_Data.xlsx) | Original project data workbook |
| [Full Analytical Report](Group%20Report.pdf) | Detailed methodology, findings, interpretations, and business recommendations |

## How to Run the Analysis

### Python

Install the required Python libraries:

```bash
pip install pandas numpy matplotlib scipy jupyter
```

Open `FreshMart_Forecasting.ipynb` in Jupyter Notebook and run the cells sequentially.

Ensure the sales dataset is located in the same directory as the notebook.

### R

Open `FreshMart_ABTest.R` in RStudio or another R environment.

Ensure the A/B test dataset is located in the working directory and run the script.

### Microsoft Excel

Open `FreshMart_Distributions.xlsx` to review the probability distribution calculations, statistical formulas, and results.

## Skills Demonstrated

- Data Analytics
- Predictive Analytics
- Business Analytics
- Retail Analytics
- Statistical Analysis
- Probability Distributions
- Time Series Analysis
- Moving Averages
- Linear Regression
- Revenue Forecasting
- Confidence Interval Estimation
- Sample Size Estimation
- A/B Testing
- Hypothesis Testing
- Data Visualization
- Business Impact Assessment
- Analytical Reporting
- Data-Driven Decision-Making

## Individual Contributions

I independently completed all components of this project, including:

- Probability distribution analysis using Microsoft Excel.
- Revenue analysis and forecasting using Python.
- Statistical calculations and confidence interval estimation.
- A/B testing and hypothesis testing using R.
- Development of analytical visualizations.
- Interpretation of statistical and business findings.
- Financial impact assessment.
- Preparation of the complete analytical report.
- Development and documentation of this GitHub repository.

## Academic Context

- Institution: Sheridan College
- Program: Applied Data Analytics & Visualization
- Academic Level: Graduate Certificate
- Semester: 1
- Year: 2026
- Project Type: Academic Retail Analytics Case Study

## Author

**Wasi Rahman**

Applied Data Analytics & Visualization

Sheridan College

GitHub: [wasirahmanprojects](https://github.com/wasirahmanprojects)

---

This project is presented for educational and professional portfolio purposes. FreshMart is a fictional business case, and the findings represent academic analysis rather than actual commercial outcomes.
