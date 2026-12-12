# COVID ANALYSIS


# COVID-19 Data Analysis (MySQL + Tableau)
I took COVID-19 case and death data, loaded it into MySQL, and wrote queries to answer a few basic questions. I then built a Tableau dashboard from the results.

[![COVID-19 dashboard](dashboard.png)](https://public.tableau.com/views/covidanalysis_17970977990930/Dashboard2?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)


**What I looked at**
How likely is someone to die if they catch COVID in Nigeria?
What share of each country's population got infected?
Which countries had the highest infection rates and death counts?
How do the numbers break down by continent?
What do the global totals look like?


**How I did it**
Created a covid_analysis database in MySQL Workbench.
Loaded the CSV (about 85,000 rows) with LOAD DATA LOCAL INFILE. I converted the dates with STR_TO_DATE and turned blank cells into NULL so they wouldn't be counted as zeros.
Wrote the analysis queries (see Covid_Analysis_Project.sql).
Exported the results as CSVs and built the dashboard in Tableau Public.


**SQL used**

GROUP BY, MAX and SUM, calculated columns (death percentage, percent of population infected), WHERE filters, and ORDER BY. I filtered out rows where continent is empty, because those are regional totals like "World" and would double count.
