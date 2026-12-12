select * from covid_deaths;

select * from covid_vaccination;
select location, date, total_cases, new_cases, total_deaths, population 
from covid_deaths order by 1,2;

-- Looking at Total Cases VS Total Deaths
-- Shows Chances Of Dying If A Person Contacts Covid In Nigeria 

select location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 as deathpercentage
 from covid_deaths where location like '%Nigeria%' order by 1,2;

-- Looking At Total Cases VS Population 
-- Shows What Percentage Of Population Got Covid 

select location, date, total_cases, population, (total_cases/population)*100 
as deathpercentage from covid_deaths order by 1,2;

-- Looking At Countries With Highest Infection Rate Compared To Population

select location, population, max(total_cases) 
AS HighestInfectionCount, max((total_cases/population))*100 
as PercentPopulationInfected from covid_deaths
 group by location, population order by PercentPopulationInfected desc;

-- Showing Countries With The Hight Deaths Count Per Population 

select location, sum(total_deaths) 
AS TotalDeathCount 
from covid_deaths 
where continent is not null and location not in ('World', 'European Union', 'International')
Group by location
order by TotalDeathCount desc;

-- Breaking Things Down By Continent 

select continent, MAX(total_deaths)
 AS TotalDeathCount from covid_deaths 
 where continent is not null group by continent order by TotalDeathCount desc;

-- Showing Continent with The Highest Deaths Count Per Population

select continent, MAX(total_deaths) AS TotalDeathCount 
from covid_deaths where continent is not null group by continent
 order by TotalDeathCount desc;


-- Global Numbers 

select sum(new_cases) 
as total_cases, sum(new_deaths) 
as total_deaths, sum(new_deaths)/sum(new_cases)*100 as deathpercentage 
from covid_deaths where continent is not null  order by 1,2;

