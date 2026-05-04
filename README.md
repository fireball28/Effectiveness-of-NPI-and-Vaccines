# Effectiveness of NPIs and Vaccines Against COVID-19

**A Global Comparison of the Effectiveness of Vaccines and Non-Pharmaceutical Interventions (NPIs) on the Battle Against COVID-19**

An econometric research project that uses Difference-in-Differences (DiD) regression to quantify the impact of government stringency measures and vaccination rates on COVID-19 death tolls across countries worldwide.

---

## Overview

During the COVID-19 pandemic, governments worldwide deployed two main tools to curb mortality: **Non-Pharmaceutical Interventions (NPIs)** — such as lockdowns, school closures, and mask mandates — and **vaccination campaigns**. This project uses panel data from Our World in Data (OWID) and Stata's `didregress` function to estimate the causal effect of each intervention on COVID-19 death rates globally.

The analysis compares countries with high vs. low stringency/vaccination rates across two distinct time windows, using a Difference-in-Differences design to isolate treatment effects.

---

## Repository Structure

```
├── Final project.do                    # Main Stata script: data processing & DiD regressions
├── owid-covid-data.csv                 # Dataset from Our World in Data (OWID)
├── didregress_stringency.rtf           # DiD regression output: NPI stringency analysis
├── didregress_vaccination.rtf          # DiD regression output: vaccination rate analysis
├── ECO372 Final Paper Log File.log     # Stata log file from the analysis run
└── ECO372 Project Paper.pdf            # Full research paper with findings and conclusions
```

---

## Methodology

### Empirical Strategy: Difference-in-Differences (DiD)

The project uses Stata's built-in `didregress` command to estimate treatment effects for two separate analyses:

#### 1. NPI Stringency Analysis
- **Treatment**: Countries with a yearly average Oxford Stringency Index > 50 (high NPI) vs. ≤ 50 (low NPI)
- **Pre-period**: June 2020
- **Post-period**: March 2021
- **Outcomes**: Total deaths per million & new deaths smoothed per million

#### 2. Vaccination Rate Analysis
- **Treatment**: Countries with a monthly average vaccination rate > 50% vs. ≤ 50%
- **Pre-period**: March 2021
- **Post-period**: November 2021
- **Outcomes**: Total deaths per million & new deaths smoothed per million

### Key Variables Generated
| Variable | Description |
|---|---|
| `stringency_monthly` | Country-level monthly average of Oxford Stringency Index |
| `stringency_yearly` | Country-level yearly average of Oxford Stringency Index |
| `vac_rate` | People vaccinated per hundred, scaled to a proportion (0–1) |
| `new_deaths_smoothed_avg` | Monthly average of smoothed new deaths per million |
| `new_treated1` | Binary treatment indicator for stringency approach |
| `treated_vax1` | Binary treatment indicator for vaccination approach |

---

## Data Source

**Our World in Data (OWID) COVID-19 Dataset** — [`owid-covid-data.csv`](./owid-covid-data.csv)

This dataset contains country-level daily COVID-19 statistics including case counts, death counts, vaccination rates, and the Oxford Stringency Index. The data is publicly available at [ourworldindata.org](https://ourworldindata.org/coronavirus).

---

## Tools & Software

- **Stata** — All data processing, variable generation, and econometric analysis
- **`didregress`** — Stata's Difference-in-Differences regression command
- **`esttab` / `eststo`** — Regression output formatting to RTF tables

---

## Getting Started

### Prerequisites

- **Stata 17+** (required for `didregress` command)
- The `estout` package for `esttab`:
  ```stata
  ssc install estout
  ```

### Running the Analysis

1. Clone the repository:
   ```bash
   git clone https://github.com/fireball28/Effectiveness-of-NPI-and-Vaccines.git
   cd Effectiveness-of-NPI-and-Vaccines
   ```

2. Open Stata and set the working directory to the cloned folder:
   ```stata
   cd "path/to/Effectiveness-of-NPI-and-Vaccines"
   ```

3. Run the main script:
   ```stata
   do "Final project.do"
   ```

This will import `owid-covid-data.csv`, generate all variables, run both DiD regressions, and output results to `didregress_stringency.rtf` and `didregress_vaccination.rtf`.

---

## Results

Regression outputs are saved as formatted RTF tables:
- **[`didregress_stringency.rtf`](./didregress_stringency.rtf)** — Effect of NPI stringency on COVID-19 mortality
- **[`didregress_vaccination.rtf`](./didregress_vaccination.rtf)** — Effect of vaccination rates on COVID-19 mortality

Full interpretation, robustness checks, and conclusions are documented in the research paper.

---

## Research Paper

The complete paper — including literature review, methodology, results, and policy implications — is available in [`ECO372 Project Paper.pdf`](./ECO372%20Project%20Paper.pdf).

---

## Authors

- **Shashwat Aggarwal**
- **Hui Jie Feng**
- **Dorje Kongsta**
- **Wendy Yeung**

*ECO372 Final Project — December 2021*

---

## License

This project is open-source and available for educational and research purposes.
