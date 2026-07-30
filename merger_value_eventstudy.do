*==============================================================================
* Financial Institutions Mergers: A Strategy Choice of Wealth Maximisation
* and Economic Value
* Hassan, M. and Giouvris, E. (2020),
*   Journal of Financial Economic Policy, 12(4), 495-529.
*   DOI: 10.1108/JFEP-06-2019-0113
*
* Original Stata specifications for the accounting-value / performance side of
* the paper. Pre-/post-merger economic value (EVA), profitability (ROA/ROE),
* sustainable growth (SGR), leverage and operating margin are related to deal
* financing and diversification strategy and the regulatory environment.
*
* The short-window CAAR and long-horizon BHAR event-study statistics are
* produced with a dedicated event-study package (e.g. Princeton "eventstudy2"
* / Datastream feeds) and are not reproduced here because their inputs are
* individual security identifiers and price histories that cannot be shared.
*
* NOTE: The assembled deal-level panel is not distributed with this repository
* (licensing restrictions). Provide your own .dta before running.
*==============================================================================

version 15
clear all
set more off

* use "Financial Institutions Mergers Value Panel.dta", clear
egen countrynum = group(AcquirerCountry)
egen regionnum  = group(Region)
xtset countrynum Year

* Financing / diversification strategy indicators
* (PaymentTypeDummy: 1 = cash; MarketDev / ProductDev / MarketPenetration flags)
local STRAT PaymentTypeDummy MarketDevelopment ProductDevelopment MarketPenetration ///
            GeographicDiversification

*------------------------------------------------------------------------------
* 1. Economic value added (pre/post windows)
*------------------------------------------------------------------------------
xtreg EVA          `STRAT' CAPRQ ACTRS SPOWER conc5, fe vce(cluster countrynum)
xtreg EVAplus1     `STRAT' CAPRQ ACTRS SPOWER conc5, fe vce(cluster countrynum)

*------------------------------------------------------------------------------
* 2. Profitability and growth
*------------------------------------------------------------------------------
xtreg ROA          `STRAT' CAPRQ ACTRS SPOWER conc5, fe vce(cluster countrynum)
xtreg SGR          `STRAT' CAPRQ ACTRS SPOWER conc5, fe vce(cluster countrynum)
xtreg OperMargin   `STRAT' CAPRQ ACTRS SPOWER conc5, fe vce(cluster countrynum)

*------------------------------------------------------------------------------
* 3. Risk / capital structure
*------------------------------------------------------------------------------
xtreg Leverage     `STRAT' CAPRQ ACTRS SPOWER conc5, fe vce(cluster countrynum)

* Short-window CAAR and long-horizon BHAR (50-230 days) are estimated separately
* in the event-study pipeline; see the published article for the full tables.

*==============================================================================
* End of file
*==============================================================================
