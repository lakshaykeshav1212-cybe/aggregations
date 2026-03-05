use world;
###Count how many cities are there in each country?
select countrycode,count(city_name) as Cou_wise_count
from city
group by countrycode
order by cou_wise_count desc;

###Display all continents having more than 30 countries.
select continent,count(country_name) as total_countries from country
group by continent
having count(country_name) > 30
order by total_countries desc;

###List regions whose total population exceeds 200 million.
select region,sum(country_pop) as tot_pop from country
group by region
having sum(country_pop) > 200000000;

##Find the top 5 continents by average GNP per country
SELECT continent, round(AVG(gnp),2) AS avg_gnp
FROM country
GROUP BY continent
ORDER BY avg_gnp DESC
limit 5;

##Find the total number of official languages spoken in each continent *************************
select c.continent,count(distinct cl.language) as con_lang from country c
join country_language cl on
c.countrycode=cl.countrycode
where cl.isofficial = "T"
group by c.continent;

## Find the maximum and minimum GNP for each continent.
select continent,max(GNP) as max_gnp,min(GNP) as min_gnp from country
 group by continent
 order by max(gnp) desc;
 
 ##Find the country with the highest average city population.
 select c.country_name, round(avg(ci.city_pop),0) as avg_city_pop
 from country c
 join city ci on
 c.countrycode=ci.countrycode
 group by country_name
 order by avg_city_pop desc
 limit 1;
 
 ## List continents where the average city population is greater than 200,000.
 select c.continent, round(avg(ci.city_pop),0) as avg_city_pop
 from country c
 join city ci on
 c.countrycode=ci.countrycode
 group by continent
 having round(avg(ci.city_pop),0) > 200000
 order by avg_city_pop desc;
 
 ##Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.
 select continent,sum(country_pop) as total_pop,round(avg(lifeexpectancy),2) as avg_le from country
 group by continent
 order by round(avg(lifeexpectancy),2) desc;
 
 ##Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million
  select continent, round(avg(lifeexpectancy),2) as avg_le, sum(country_POP) as tot_pop from country
  group by continent
  having tot_pop > 200000000
  order by avg_le desc
  limit 3;


 






















