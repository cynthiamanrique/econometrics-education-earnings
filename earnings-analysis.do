*ECON 3112 FINAL PROJECT*
*Cynthia Manrique
*Anisha Nannapaneni
*Shaina Bothra
*Aryan Das
*Lea Ahmad
*Jamia Berry

*==========================================================
* SECTION 1: DATA PREPARATION
*==========================================================
version 19.0
clear all
set more off
capture log close
log using "Final_Project_Results.log", replace text

* Dataset: IPUMS CPS, 2022-2024
* Original dataset was precleaned by the course instructor.
* The dataset is not distributed with this repository.
* Update the file path below to your local copy before running.

use "Precleaned_Short_Version.dta", clear

*Restrict sample to employed workers ages 25-64
keep if empstat == 1
keep if inrange(age_num, 25, 64)

*Keep positive annual earnings
keep if wage_num > 0 & !missing(wage_num)

*Keep valid weekly working hours
keep if inrange(hours_num, 1, 98)

*Keep valid observations for our model variables
keep if inlist(sex, 1, 2)
keep if inlist(married, 0, 1)
keep if inrange(educ_group, 1, 5)
keep if inrange(industry_group, 1, 13)

*Randomly select 100,000 observations
set seed 3112
sample 100000, count

*Create female dummy variable
generate byte female = (sex == 2)

label define female_lbl 0 "Male" 1 "Female"
label values female female_lbl

*Create natural log of annual earnings
generate double ln_wage = ln(wage_num)

*Verify the final sample
count

*Save prepared analysis dataset
save "analysis_sample.dta", replace

*==========================================================
* SECTION 2: DESCRIPTIVE STATISTICS & CORRELATION ANALYSIS
*==========================================================

*2.1 Descriptive statistics
tabstat wage_num ln_wage age_num hours_num female married, ///
    statistics(n mean sd min max) columns(statistics)

*2.2 Frequency distributions for categorical variables
tabulate educ_group
tabulate female
tabulate married

*2.3 Pairwise correlation analysis
pwcorr ln_wage age_num hours_num female married, sig

*Education is ordinal, so use Spearman correlation
spearman ln_wage educ_group

*2.4 Descriptive graph: Median earnings by education group
graph bar (median) wage_num, ///
    over(educ_group, label(angle(35))) ///
    ytitle("Median Annual Earnings ($)") ///
    title("Median Annual Earnings by Education Level")

*Save graph for final report
graph export "median_earnings_by_education.png", replace
 *==========================================================
* SECTION 3: MODEL 1 - BASELINE REGRESSION
*==========================================================

*Model 1: Log earnings explained by education level
*Reference category: High School (educ_group = 2)

regress ln_wage ib2.educ_group

*Store results for later comparison
estimates store Model1

*==========================================================
* SECTION 4: MODEL 2 - MULTIPLE REGRESSION
*==========================================================

*Model 2: Add age and gender to the baseline model
*Reference groups: High School and Male

regress ln_wage ib2.educ_group age_num i.female

*Store Model 2 results
estimates store Model2

*Compare Models 1 and 2
estimates table Model1 Model2, b(%9.4f) se(%9.4f) stats(N r2)

*==========================================================
* SECTION 5: MODEL 3 - MARITAL STATUS & HOURS WORKED
*==========================================================

* Model 3: Add marital status and weekly hours worked
regress ln_wage ib2.educ_group age_num i.female ///
    i.married hours_num

estimates store Model3

* Joint F-test: Marital status and hours worked
test 1.married hours_num

*==========================================================
* SECTION 6: MODEL 3B - INDUSTRY CONTROLS
*==========================================================

*Examine industry categories and their labels
tabulate industry_group

*Add industry controls; category 1 is the reference
regress ln_wage ib2.educ_group age_num i.female ///
    i.married hours_num ib1.industry_group

estimates store Model3B

*Compare Model 3 and Model 3B
estimates table Model3 Model3B, ///
    b(%9.4f) se(%9.4f) stats(N r2 r2_a)
	
*Test whether industry controls are jointly significant
testparm i.industry_group

*=========================================================
* SECTION 7: MODEL 4 - EDUCATION & GENDER INTERACTION
*=========================================================

* Test whether education-earnings relationships differ by gender
* Retain Model 3B controls

regress ln_wage ib2.educ_group##i.female age_num ///
    i.married hours_num ib1.industry_group

* Store Model 4 results
estimates store Model4

* Joint test of education-gender interactions
testparm i.educ_group#i.female

* Compare Model 3B and Model 4
estimates table Model3B Model4, ///
    b(%9.4f) se(%9.4f) stats(N r2 r2_a)

*========================================================
* SECTION 8: HETEROSKEDASTICITY AND ROBUST STANDARD ERRORS
*========================================================

*Restore Model 4
estimates restore Model4

*Breusch-Pagan test for heteroskedasticity
estat hettest, rhs

*Generate residuals and fitted values
predict double m4_resid if e(sample), residuals
predict double m4_fitted if e(sample), xb

*Generate squared residuals and fitted values
gen double m4_resid2 = m4_resid^2
gen double m4_fitted2 = m4_fitted^2

*Special White test for heteroskedasticity
regress m4_resid2 m4_fitted m4_fitted2

*Calculate LM statistic
scalar whiteLM = e(N)*e(r2)

*Joint F-test
test m4_fitted m4_fitted2

*Display LM statistic and p-value
display whiteLM
display chi2tail(2, whiteLM)

*Reestimate Model 4 using robust standard errors
regress ln_wage ib2.educ_group##i.female age_num ///
    i.married hours_num ib1.industry_group, vce(robust)

*Store robust model
estimates store Model4Robust

*Compare conventional and robust standard errors
estimates table Model4 Model4Robust, ///
    b(%9.4f) se(%9.4f) stats(N r2)

*Robust joint test of education-gender interactions
testparm i.educ_group#i.female

*Robust joint test of industry controls
testparm i.industry_group

*T-test: Bachelor's degree vs. High School (among men)
lincom 4.educ_group

*Joint test of all education categories
testparm i.educ_group

*Close and save the results log
log close