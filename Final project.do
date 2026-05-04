*-------------------------------------------------------------------------------
* Purpose	: A Global Comparison of the Effectiveness of Vaccines and Public Health Interventions on the Battle Against COVID-19
* Author	: Shashwat Aggarwal, Hui Jie Feng, Dorje Kongsta, Wendy Yeung
* Created	: 05/12/2021		
* Updated on: 20/12/2021	
*-------------------------------------------------------------------------------
clear
import delimited using owid-covid-data.csv,  clear

*-------------------------------------------------------------------------------
* GENERATING VARIABLES FOR ANALYSIS
*-------------------------------------------------------------------------------
* Converting date to numeric dates
gen date1 = date(date,"YMD")

* Converting date to numeric dates
format date1 %td
gen month = month(date1)
gen year = year(date1)

* Creating some variables for future use
egen new_deaths_smoothed_avg = mean(new_deaths_smoothed_per_million), by (location month year)
egen location_group = group(location)

* Creating a country average stringency_index for each month
egen stringency_monthly=mean(stringency_index), by(location month year)

* Vaccination rate variable generation
gen vac_rate = people_vaccinated_per_hundred/100


*-------------------------------------------------------------------------------
* STRINGENCY APPROACH WITH STATA'S didregress FUNCTION 
*-------------------------------------------------------------------------------
preserve
	egen stringency_yearly=mean(stringency_index), by(location year)
	drop if missing(stringency_yearly)
	gen new_treated1 = (stringency_yearly>50) & !missing(stringency_yearly)

	gen new_time = .
	replace new_time=0 if month == 6 & year==2020
	replace new_time=1 if month == 3 & year==2021
	
	drop if missing(new_time)
	drop if missing(new_treated)
	
	eststo didregress_smoothed_string: didregress (new_deaths_smoothed_per_million) (new_treated1), group(location_group) time(new_time)
	eststo didregress_total_strin: didregress (total_deaths_per_million) (new_treated1), group(location_group) time(new_time)
	esttab didregress_total_strin didregress_smoothed_string using "didregress_stringency.rtf", mtitles("Total Deaths Per Million" "New Deaths Smoothed Per Million") replace label se star(* 0.10 ** 0.05 *** 0.01)
restore

*-------------------------------------------------------------------------------
* VACCINATION APPROACH WITH STATA'S didregress FUNCTION 
*-------------------------------------------------------------------------------

preserve
	egen vaccine_monthly=mean(vac_rate), by(location month) 
	drop if missing(vaccine_monthly)
	gen treated_vax1 = (vaccine_monthly>0.5) & !missing(vaccine_monthly)
	
	gen new_time = .
	replace new_time=0 if month == 3 & year==2021
	replace new_time=1 if month == 11 & year==2021
	
	drop if missing(new_time)
	drop if missing(treated_vax1)
	
	eststo didregress_smoothed_vax: didregress (new_deaths_smoothed_per_million) (treated_vax1), group(location_group) time(new_time)
	eststo didregress_total_vax: didregress (total_deaths_per_million) (treated_vax1), group(location_group) time(new_time)
	esttab didregress_smoothed_vax didregress_total_vax using "didregress_vaccination.rtf", replace
restore
