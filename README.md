# Educational Attainment, Gender & Annual Earnings in the United States

**UNC Charlotte | ECON 3112 — Econometrics | Fall 2026**

Academic Group Research Project | Statistical Modeling & Economic Analysis

## Project Overview

This research project examines the relationship between educational attainment and annual earnings among employed individuals in the United States. Our objective was to determine whether higher educational attainment is associated with higher earnings after accounting for demographic and labor market characteristics.

We also investigated whether education-related earnings differences vary between men and women and how additional explanatory variables influence our regression estimates.

Using Stata 19, our team conducted an econometric analysis of 100,000 observations drawn from Current Population Survey (CPS) data obtained through IPUMS for 2022–2024.

## Research Objectives

- Examine the relationship between educational attainment and annual earnings.
- Evaluate the influence of demographic and labor market characteristics on earnings.
- Determine whether marital status and weekly working hours are jointly significant.
- Investigate whether education-related earnings premiums differ by gender.
- Evaluate model specifications and address heteroskedasticity through robust statistical inference.

## Tools and Skills

| Tool | Application |
|---|---|
| Stata 19 | Statistical analysis and econometric modeling |
| Stata Do-file | Documented and reproducible analytical workflow |
| Microsoft Word | Research documentation and statistical reporting |
| PowerPoint | Presentation and communication of research findings |

Additional analytical skills applied throughout the project include:

- Random sampling and sample selection
- Descriptive statistics and data visualization
- Pearson and Spearman correlation analysis
- Ordinary Least Squares (OLS) regression
- Categorical and indicator variables
- Logarithmic transformations
- Interaction terms
- Individual t-tests and joint F-tests
- Heteroskedasticity testing
- Robust standard errors
- Statistical and economic interpretation

## Data Source and Sample

The original dataset was obtained from IPUMS CPS and precleaned by our course instructor. Our team applied additional sample restrictions, selected the analytical sample, created variables, and conducted the statistical analysis.

| Sample Characteristic | Value |
|---|---:|
| Observations | 100,000 |
| Data period | 2022–2024 |
| Age range | 25–64 |
| Mean annual earnings | $76,138.52 |
| Mean age | 44.05 years |
| Mean weekly working hours | 40.60 |
| Female observations | 48.23% |
| Married observations | 60.88% |
| Random seed | 3112 |

The analysis was restricted to employed individuals with positive annual earnings and valid observations for the variables included in the regression models.

A fixed random seed was used to support reproducibility.

## Research Hypotheses

| Hypothesis | Research Question |
|---|---|
| H1 | Is higher educational attainment positively associated with annual earnings? |
| H2 | Are marital status and weekly hours worked jointly significant in explaining earnings differences? |
| H3 | Does the relationship between educational attainment and earnings differ between men and women? |

## Exploratory Analysis

Preliminary analysis included descriptive statistics, frequency distributions, Pearson pairwise correlations, Spearman rank correlation, and graphical analysis.

### Median Annual Earnings by Education Level

![Median Annual Earnings by Education Level](median-earnings-by-education.png)

*Source: IPUMS CPS analytical sample, 2022–2024.*

Median annual earnings increased across educational attainment categories, ranging from approximately $32,000 among workers without a high school diploma to $90,000 among workers with graduate degrees.

The Spearman rank correlation between educational attainment and log annual earnings was 0.4093, indicating a moderate positive association.

These preliminary findings motivated further analysis using multiple regression models to account for other observable worker characteristics.

## Econometric Methodology

Our team estimated five OLS regression specifications, progressively introducing explanatory variables to evaluate changes in coefficient estimates and model explanatory power.

The dependent variable was the natural logarithm of annual wage and salary earnings.

| Model | Specification | R² |
|---|---|---:|
| Model 1 | Educational attainment | 0.1236 |
| Model 2 | Education, age, and gender | 0.1815 |
| Model 3 | Model 2 + marital status and weekly hours | 0.3424 |
| Model 3B | Model 3 + industry controls | 0.3654 |
| Model 4 | Model 3B + education-by-gender interactions | 0.3655 |

The final model explained approximately 36.55% of the variation in log annual earnings.

For the log-linear regression models, coefficients were converted into percentage differences using:

**Percentage difference = 100 × [exp(β) − 1]**

This transformation supported more meaningful interpretations of the estimated relationships.

## Key Findings

### Education and Earnings

Higher educational attainment was positively associated with earnings throughout the regression specifications.

The relationship remained statistically significant after introducing demographic and labor market controls.

### Demographic and Labor Market Characteristics

Marital status, weekly working hours, and industry of employment contributed additional explanatory power.

The estimated conditional gender earnings gap narrowed as additional explanatory variables were introduced:

**34.1% → 22.1% → 19.2%**

These changes demonstrate the importance of model specification when interpreting relationships between economic variables.

### Education-by-Gender Interaction

The final regression model examined whether education-related earnings premiums differed between men and women.

| Educational Attainment | Men | Women | Robust Interaction p-value |
|---|---:|---:|---:|
| Less than high school | −20.8% | −19.4% | 0.517 |
| High school | Reference | Reference | — |
| Some college | +19.4% | +18.2% | 0.460 |
| Bachelor's degree | +71.8% | +65.9% | 0.009 |
| Graduate degree | +122.0% | +111.7% | 0.002 |

These estimates represent percentage differences in conditional geometric mean earnings relative to high school graduates of the same gender, holding other included characteristics constant.

The robust joint F-test for the education-by-gender interaction terms produced a p-value of 0.0040, supporting the hypothesis that education-related earnings associations differ by gender.

## Model Diagnostics and Statistical Inference

To evaluate the reliability of conventional statistical inference, we conducted heteroskedasticity tests and compared conventional and robust standard errors.

| Statistical Test | Result | p-value |
|---|---:|---:|
| Joint significance of marital status and weekly hours | F = 12,233.54 | < 0.001 |
| Joint significance of industry controls | F = 302.46 | < 0.001 |
| Education-by-gender interaction — robust | F = 3.84 | 0.0040 |
| Breusch–Pagan test | χ² = 5,126.90 | < 0.001 |
| Special White test | LM = 2,260.86 | < 0.001 |

Both heteroskedasticity tests rejected the null hypothesis of constant error variance. Consequently, heteroskedasticity-robust standard errors were used in the final model to support statistical inference.

All three research hypotheses were supported by the analysis.

## My Contributions & Project Leadership

As the project lead of our six-member research team, I coordinated project responsibilities, guided the analytical workflow, and worked to ensure consistency between our statistical analysis, written research paper, and final presentation.

My responsibilities involved both the technical and collaborative aspects of the project, including:

- Coordinating team responsibilities, deadlines, and research deliverables.
- Leading the development and organization of the Stata do-file.
- Applying sample restrictions and selecting a random sample of 100,000 observations.
- Developing and comparing five econometric regression specifications.
- Conducting hypothesis tests and model diagnostics.
- Interpreting regression coefficients, statistical significance, and model explanatory power.
- Assisting team members with Stata and the interpretation of statistical results.
- Reviewing research contributions for analytical accuracy and consistency.
- Consolidating individual contributions into a cohesive 15-page research paper.
- Coordinating the preparation and delivery of the final research presentation.

Leading this project strengthened my technical and statistical skills while also improving my ability to manage a collaborative analytical project, communicate complex findings, and maintain the quality and consistency of research deliverables.

## Economic and Business Implications

Our findings highlight the importance of considering multiple factors when examining earnings differences.

Potential applications of this research include:

- Workforce development and professional training
- Compensation and workforce analytics
- Educational investment decisions
- Talent development and career advancement
- Labor market and economic research

The findings also highlight areas for further research into barriers that may affect individuals' ability to translate educational qualifications into economic opportunities.

## Project Files

| File | Description |
|---|---|
| [Research Paper](research-paper.pdf) | Complete research report, methodology, regression results, statistical tests, references, and appendices. |
| [Stata Do-file](earnings-analysis.do) | Documented analytical workflow, regression models, hypothesis testing, and diagnostic procedures. |
| [Research Presentation](research-presentation.pdf) | Visual summary of the research objectives, methodology, findings, and economic implications. |
| [Earnings Visualization](median-earnings-by-education.png) | Median annual earnings across educational attainment categories. |

## Reproducing the Analysis

The analysis was conducted using Stata 19.

The instructor-prepared dataset is not distributed with this repository. Users with access to an equivalent prepared dataset must update the dataset path in the do-file before running the analysis.

The original data source is available through [IPUMS CPS](https://cps.ipums.org/cps/).

Dataset citation: Flood et al. (2026). IPUMS CPS: Version 14.0.

[Dataset DOI](https://doi.org/10.18128/D030.V14.0)

Exact replication requires the same instructor-prepared dataset, variable definitions, coding, and sample selection procedure.

## Limitations

- The analysis uses observational data and identifies conditional associations rather than causal relationships.
- Occupation, individual ability, family background, and actual work experience were unavailable as explanatory variables.
- Restricting the sample to employed individuals with positive earnings may introduce sample selection bias.
- Measurement error may affect reported earnings, education, and working hours.
- Potential nonlinear relationships may not be fully captured by the model specifications.
- Robust standard errors address heteroskedasticity in statistical inference but do not eliminate omitted variable bias.

## Project Reflection

One of my biggest takeaways from this project was understanding that statistical significance alone does not tell the entire story of a dataset. Developing meaningful conclusions requires evaluating model assumptions, understanding the limitations of the available data, and interpreting results within the appropriate economic context.

This experience reinforced my interest in using statistical analysis to investigate complex questions, identify meaningful patterns, and support strategic, data-driven decision-making.

## Project Attribution

This research was completed collaboratively by a six-member student team as part of ECON 3112 — Econometrics at UNC Charlotte during Fall 2026.

The original dataset was prepared by the course instructor. The sample selection, econometric analysis, interpretation, and research deliverables were completed as part of our academic group project.

Full team attribution and academic references are included in the research paper.
