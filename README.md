# Retail Demand Forecasting & Inventory Optimization

An end-to-end data analytics project combining machine learning,
time series forecasting, SQL, inventory optimization, and
interactive business intelligence dashboards using the M5 retail
sales dataset.

## 1. Business Problem

Retail companies face two major inventory challenges:

- Understocking, which may result in lost sales.
- Overstocking, which increases inventory costs.

The objective of this project is to investigate how historical
sales data, machine learning, and demand uncertainty can support
better inventory ordering decisions.

## 2. Dataset

The project uses the Walmart M5 Forecasting dataset.

The analysis focuses on:

- Store: CA_1
- Category: FOODS
- 20 high-volume products selected using historical sales
- 1,913 days of sales observations
- Daily sales, calendar information, and weekly selling prices
- A forecasting horizon of 28 days

## 3. Project Workflow

1. Data collection and preparation
2. Exploratory data analysis
3. Data quality assessment
4. Time series forecasting
5. Feature engineering
6. Machine learning model development
7. Rolling backtesting
8. Forecast error analysis
9. Inventory optimization under uncertainty
10. Multi-product policy evaluation
11. Sensitivity analysis
12. SQL-based business analytics
13. Interactive dashboard development

## 4. Forecasting Models

The following forecasting approaches were investigated:

- Moving Average
- Seasonal Naive
- Gradient Boosting
- Gradient Boosting with Historical Features

Historical features include lagged sales, rolling means,
rolling standard deviations, and calendar information.

Model performance was evaluated using MAE, RMSE, and Bias.

## 5. Inventory Optimization

Four inventory ordering policies were evaluated:

- Historical Newsvendor
- Previous 28-Day Sales
- ML Point Forecast
- Forecast-Based Newsvendor

The Forecast-Based Newsvendor combines machine learning
predictions with historical out-of-sample forecast errors
to generate empirical demand scenarios.

The ordering decision minimizes the expected shortage
and overage costs.

## 6. Experimental Design

- 20 products
- 24 rolling forecasting periods per product
- 480 machine learning model fits
- 12 initial calibration periods
- 12 inventory evaluation periods
- 4 inventory ordering policies
- 960 policy evaluations

Products were selected using data available before the
first backtesting period.

Forecast errors were updated sequentially after each
forecasting period.

## 7. Key Results

| Inventory Policy | Total Simulated Cost | Fill Rate |
|---|---:|---:|
| Forecast-Based Newsvendor | 63,297 | 97.66% |
| ML Point Forecast | 71,850 | 92.89% |
| Previous 28-Day Sales | 97,428 | 87.84% |
| Historical Newsvendor | 119,124 | 99.50% |

Under the assumed shortage-to-overage cost ratio of 5:1,
the Forecast-Based Newsvendor achieved:

- 35.03% lower simulated costs compared with the
  previous 28-day sales ordering policy.
- 46.86% lower simulated costs compared with the
  Historical Newsvendor.
- 11.90% lower simulated costs compared with
  direct ML-based ordering.
- A simulated fill rate of 97.66%.
- Lower costs for 17 of the 20 products compared
  with the previous-sales baseline.

## 8. Sensitivity Analysis

Five shortage-to-overage cost ratios were investigated:
1:1, 2:1, 5:1, 10:1, and 20:1.

The analysis evaluates fixed ordering decisions under
alternative cost assumptions.

![Sensitivity Analysis](results/sensitivity_analysis.png)

## 9. SQL Business Analytics

SQLite was used to perform business-oriented analysis:

- KPI calculation
- Inventory policy comparison
- Product-level cost analysis
- Policy ranking using window functions
- Cost savings analysis using conditional aggregation

## 10. Interactive Dashboards

The following dashboards were developed using Plotly:

- [Inventory Dashboard](dashboard/inventory_dashboard.html)
- [Product Savings](dashboard/product_savings_dashboard.html)
- [Policy Comparison](dashboard/policy_comparison.html)

Download the HTML files and open them in a browser
to explore the interactive visualizations.

## 11. Technologies

- Python
- Pandas
- NumPy
- Scikit-learn
- SQL and SQLite
- Matplotlib
- Plotly
- Google Colab
- Git and GitHub

## 12. Repository Structure

    notebooks/     Data analysis and modeling notebooks
    sql/           SQL analysis scripts
    data/          Data download instructions
    results/       Experimental results and figures
    dashboard/     Interactive HTML dashboards
    images/        Project visualization assets

## 13. Reproducibility

Install the required Python packages:

    pip install -r requirements.txt

Download the original M5 data files and follow the
instructions in the data directory.

The notebook was developed in Google Colab and uses
Google Drive paths that may need to be adapted.

## 14. Limitations

- Observed sales are used as a proxy for actual demand.
- Actual inventory levels and lost sales are unavailable.
- Inventory costs are hypothetical.
- Inventory is not carried forward between periods.
- The analysis covers selected food products in one store.
- Sensitivity analysis does not re-optimize the orders.
- The historical evaluation is exploratory rather than
  an independent prospective validation.

The reported cost reductions are simulation results,
not actual financial savings achieved by Walmart.

## 15. Conclusion

This project demonstrates how data analytics, machine
learning, and mathematical optimization can be integrated
to support retail inventory decisions.

The results highlight the importance of evaluating
forecasting models not only through prediction accuracy
but also through their economic impact under uncertainty.
