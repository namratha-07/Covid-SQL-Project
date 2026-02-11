select *
from PortfolioProject..Covid_Deaths
where continent is not null
order by location, date_converted

--select *
--from PortfolioProject..Covid_Vaccinations
--order by location, date_converted

Select Location, date, total_cases, new_cases, total_deaths, population
from PortfolioProject..Covid_Deaths
where continent is not null
order by location, date_converted

--Looking at total_cases vs total_deaths
--Percentage of deaths in the country
Select Location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 as DeathPercentage
from PortfolioProject..Covid_Deaths
where Location = 'India'
and continent is not null
order by location, date_converted

--Looking at total cases vs population
--Percentage of people who got covid
Select Location, date, total_cases, population, (total_cases/population)*100 as InfectedPercentage
from PortfolioProject..Covid_Deaths
--where Location = 'India'
order by location, date_converted

 --Looking at countries with highest infection rate compared to population
 Select Location, max(total_cases) as HighestInfectionCount, population , max((total_cases/population))*100 as InfectedPercentage
from PortfolioProject..Covid_Deaths
--where Location = 'India'
group by Location, population
order by InfectedPercentage desc

 --Looking at countries with Total Death count per population
 Select Location, max(total_deaths) as TotalDeathCount
from PortfolioProject..Covid_Deaths
where continent is not null
--where Location = 'India'
group by Location
order by TotalDeathCount desc

-- LETS BREAK THINGS DOWN BY CONTINENT 
-- showing coninents with highest death count
 Select continent, max(total_deaths) as TotalDeathCount
from PortfolioProject..Covid_Deaths
where continent is not null
--where Location = 'India'
group by continent
order by TotalDeathCount desc

--GLOBAL NUMBERS

Select  date_converted, sum(new_cases), SUM(new_deaths)--, total_deaths, (total_deaths/total_cases)*100 as DeathPercentage
from PortfolioProject..Covid_Deaths
--where Location = 'India'
where continent is not null
group by date_converted
order by 1,2

UPDATE PortfolioProject..Covid_Deaths
SET date_converted = TRY_CONVERT(date, [date], 105);

Select  date_converted, sum(new_cases) as total_cases,SUM(new_deaths) as total_deaths, (sum(new_deaths)/sum(new_cases))*100 as DeathPercentage
from PortfolioProject..Covid_Deaths
--where Location = 'India'
where continent is not null
group by date_converted
order by 1,2



Select * from PortfolioProject..Covid_Vaccinations

UPDATE PortfolioProject..Covid_Vaccinations
SET date_converted = TRY_CONVERT(date, [date], 105);

Select * 
from PortfolioProject..Covid_Deaths dea
join PortfolioProject..Covid_Vaccinations vac
on dea.location = vac.location
and dea.date_converted = vac.date_converted

--- Looking total population vs vaccinations

Select dea.continent, dea.location, dea.date_converted, dea.population, vac.new_vaccinations
from PortfolioProject..Covid_Deaths dea
join PortfolioProject..Covid_Vaccinations vac
on dea.location = vac.location
and dea.date_converted = vac.date_converted
where dea.continent is not null
order by 1,2,3


Select dea.continent, dea.location, dea.date_converted, dea.population, vac.new_vaccinations,
sum(vac.new_vaccinations) over (partition by dea.location order by dea.location , dea.date_converted) as RollingPeopleVaccinated
from PortfolioProject..Covid_Deaths dea
join PortfolioProject..Covid_Vaccinations vac
on dea.location = vac.location
and dea.date_converted = vac.date_converted
where dea.continent is not null
order by 2,3





--- USE CET

with PopVsVac (continent, location, date_converted, population, new_vaccinations, RollingPeopleVaccinated)
as
(
Select dea.continent, dea.location, dea.date_converted, dea.population, vac.new_vaccinations,
sum(vac.new_vaccinations) over (partition by dea.location order by dea.location , dea.date_converted) as RollingPeopleVaccinated
from PortfolioProject..Covid_Deaths dea
join PortfolioProject..Covid_Vaccinations vac
on dea.location = vac.location
and dea.date_converted = vac.date_converted
where dea.continent is not null
--order by 2,3

)
select *, (RollingPeopleVaccinated/population)*100 
from PopVsVac


---- temp table

drop table #PercentPopulationVaccinated

CREATE TABLE #PercentPopulationVaccinated
(
    continent nvarchar(255),
    location nvarchar(255),
    date_converted date,
    population numeric,
    new_vaccinations numeric,
    RollingPeopleVaccinated numeric
)
insert into #PercentPopulationVaccinated
Select dea.continent, dea.location, dea.date_converted, dea.population, vac.new_vaccinations,
sum(vac.new_vaccinations) over (partition by dea.location order by dea.location , dea.date_converted) as RollingPeopleVaccinated
from PortfolioProject..Covid_Deaths dea
join PortfolioProject..Covid_Vaccinations vac
on dea.location = vac.location
and dea.date_converted = vac.date_converted
--where dea.continent is not null
--order by 2,3

select *, (RollingPeopleVaccinated/population)*100 
from #PercentPopulationVaccinated

-- creating view to store data for later visualizations

create view PercentPopulationVaccinated as
Select dea.continent, dea.location, dea.date_converted, dea.population, vac.new_vaccinations,
sum(vac.new_vaccinations) over (partition by dea.location order by dea.location , dea.date_converted) as RollingPeopleVaccinated
from PortfolioProject..Covid_Deaths dea
join PortfolioProject..Covid_Vaccinations vac
on dea.location = vac.location
and dea.date_converted = vac.date_converted
--where dea.continent is not null
--order by 2,3