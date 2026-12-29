# UPI Reliability and Decline Exposure

**An independent NPCI UPI data analytics portfolio case study**  
**Tools:** Microsoft Power BI · Power Query · DAX  
**Scope:** Seven data series · Four interactive dashboard pages

> This is an independent portfolio project and is not affiliated with, endorsed by, or an official report from NPCI. The analysis is intended to prioritize further investigation, not to assign blame or assess a bank's overall service quality.

## Project overview

This project explores India's UPI payment ecosystem through reported remitter-bank approvals, business declines, technical declines, estimated transaction exposure, and bank downtime. It also examines monthly UPI product statistics, application activity, merchant categories, and P2P versus P2M transaction patterns.

The central business question is:

**A high decline rate does not always mean the highest transaction exposure. Which banks and parts of the UPI ecosystem may warrant further investigation when both transaction rates and volumes are considered?**

A bank with a high decline rate but a small transaction base may have lower estimated decline volume than a bank with a moderate rate and a much larger transaction base. Reported downtime is examined separately as complementary evidence; this project does not establish that downtime causes transaction declines.

## Business objectives

- Compare reported approval, business-decline, and technical-decline rates by remitter bank and month.
- Estimate approved and declined transaction volumes using bank-month transaction volume and reported percentages.
- Summarize reported UPI downtime duration and incident frequency.
- Explore national UPI activity, application volumes, merchant categories, and P2P/P2M composition.
- Document missing values, anomalies, duplicate business keys, and differences in reporting periods.

## Dashboard pages

### 1. UPI Overview

<img width="933" height="602" alt="UPI Overview dashboard" src="https://github.com/user-attachments/assets/218cc5de-dc83-4254-941f-620eb060ba68" />


- Monthly UPI transaction volume and value.
- Number of banks live on UPI.
- Month-over-month transaction growth and participation trends.
- Year-month filtering.

### 2. Bank Reliability & Decline Exposure

<img width="936" height="600" alt="Bank Reliability and Decline Exposure dashboard" src="https://github.com/user-attachments/assets/ba333a81-14e3-421b-a717-b421560be7a5" />


- Remitter transaction volume and weighted approval, business-decline, and technical-decline rates.
- Top banks by estimated declined transaction volume.
- Business versus technical decline comparison.
- Bank approval trend and investigation summary.

### 3. Bank Downtime Analysis

<img width="932" height="603" alt="Bank Downtime Analysis dashboard" src="https://github.com/user-attachments/assets/6f7408d1-e9f3-4910-8473-0964ab7dc5d7" />


- Total downtime hours, incident count, average downtime per incident, and banks with reported downtime.
- Top banks by downtime duration and incident frequency.
- Monthly downtime trend.
- Bank downtime summary.

### 4. UPI Transaction Ecosystem

<img width="675" height="433" alt="UPI Transaction Ecosystem dashboard" src="https://github.com/user-attachments/assets/a02a0d65-0331-47bb-88dd-cfcd7e28c46c" />

- Application transaction volume and value.
- Top UPI applications and merchant categories.
- P2P versus P2M transaction composition and P2M share.
- Monthly application transaction trends.

## Dashboard readings

Values as displayed with all months selected. They are not yet verified against source files.

| Measure | Displayed value |
|---|---:|
| Approval rate (remitter) | 91.82% |
| Business decline rate | 7.53% |
| Technical decline rate | 0.65% |
| Banks live on UPI (Nov 2026) | 763 |
| Banks with reported downtime | 76 |
| Average downtime per incident | 4.00 hours |

- State Bank of India shows the most estimated declined transactions.
- State Bank of India also shows the most downtime hours (863) and incidents.
- These are absolute counts, so a bank's size affects them. They do not rank service quality.

## Data sources and model scope

The working Power BI model uses seven cleaned CSV data series:

| Dataset / model table | Purpose |
|---|---|
| `bankwise_bdtd_stats` | Bank-month remitter performance: volume, approval %, business-decline %, technical-decline %, and reversal counts |
| `downtime_stats` | Bank-month/product downtime hours and incident counts |
| `headline_product_stats` | Historical UPI product transaction volume, value, and banks live |
| `upi_appwise_stats` | Application-month transaction volume and value |
| `upi_mcc_category_stats` | Merchant category-month volume, value, and volume tier |
| `upi_monthly_stats` | Short monthly UPI summary for April–November 2026 |
| `upi_p2p_p2m_stats` | Monthly P2P/P2M transaction volume and value |

**Raw data collection source:** [India Data Portal – National Payments Corporation of India (NPCI) dataset](https://ckan.indiadataportal.com/dataset/national-payments-corporation-of-india-npci)  
**Specific resource used:** [India Data Portal – NPCI resource](https://ckandev.indiadataportal.com/dataset/national-payments-corporation-of-india-npci/resource/ad7426e7-c6a5-4954-ade6-a8270d3408d7)  
**Official reference/context:** [NPCI – UPI Product Statistics](https://www.npci.org.in/product/upi/product-statistics)

The raw data was collected from the India Data Portal resource above. The NPCI product statistics page is a reference for context.

Coverage differs by series: bankwise performance was reviewed for 2020–2026, downtime for 2023–2026, and the short UPI summary for April–November 2026. These are not a common observation window unless filtered accordingly.

## Data preparation and validation

The preparation process included:

- Preserving genuine zero values and keeping missing numeric values as null rather than treating blanks as zero.
- Flagging 48 out-of-range debit-reversal-success percentage values in the initial bankwise file for source verification.
- Identifying repeated bank-month keys and repeated downtime bank-date-product keys for review rather than blindly deleting records.
- Converting `HH:MM` downtime strings to decimal hours, including durations greater than 24 hours.
- Filtering non-UPI rows from multi-product datasets for UPI-only visuals while retaining raw source copies separately.
- Creating a `DateTable` and `DimBank`, and standardizing bank names before relating bank performance and downtime.
- Restoring the appwise reporting date so YearMonth slicers could filter application visuals.

## Analytical measures

| Measure | Definition |
|---|---|
| Approved / business-declined / technical-declined transactions | Sum of bank-month volume × respective percentage ÷ 100 |
| Approval / business-decline / technical-decline rate | Respective estimated volume divided by total bankwise volume; display as a percentage |
| Total declined volume | Estimated business-declined volume + estimated technical-declined volume |
| Total downtime hours | Sum of numeric decimal downtime hours |
| Downtime incidents | Sum of reported incident count |
| Average downtime per incident | Total downtime hours ÷ total incidents |
| P2M share | P2M volume ÷ total P2P and P2M volume |

Rates should be weighted by transaction volume rather than calculated as a simple average of bank percentages. Estimated declined transactions are transaction counts, not unique affected customers.

## Key interpretation and limitations

- Bankwise performance in this project contains remitter records only.
- Different datasets have different reporting periods and should not be treated as one common time series without filtering.
- Bankwise, appwise, merchant, P2P/P2M, and national totals can represent overlapping transactions; do not add these totals together.
- Downtime is complementary evidence, not proof of the cause of transaction declines.
- A missing record is not evidence of zero incidents.
- Unusual reversal percentages and duplicate keys require source-level validation.
- Dashboard screenshots are illustrative evidence of report construction, not independently verified national statistics.
- Reconcile KPI values against the original source series, selected month, and units before publishing exact findings or bank rankings.

## Repository contents

```text
.
├── README.md
├── dashboard/              # Power BI PBIX file
├── screenshots/            # Four dashboard pages
├── documentation/          # Project report and presentation
├── datasets/cleaned/       # Cleaned CSV datasets
├── dax/                    # DAX measures
└── methodology/            # Measure definitions
```

## Conclusion

The four-page Power BI report brings together remitter-side UPI decline exposure, reported bank downtime, and broader ecosystem activity. It provides a structured starting point for investigation while documenting important data-quality and interpretation limitations. Remaining source-level validations and reporting-period checks should be completed before publishing definitive numerical findings or bank rankings.

## Author

**Sridhar C**  
B.Tech – Information Technology  
Independent Data Analytics Portfolio Project

---

### Disclaimer

This project is an independent educational and portfolio case study. It is not an official NPCI publication and does not represent an official evaluation of any bank, UPI application, or payment service provider.
