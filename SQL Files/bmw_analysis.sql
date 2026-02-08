/* ++++++++++++++++++++++++++++++++++++++++
	First Look at Dataset
++++++++++++++++++++++++++++++++++++++++ */

-- Renaming table

ALTER TABLE IF EXISTS bmw RENAME TO bmw_data;

-- Dataset peek

SELECT *
FROM bmw_data
LIMIT 10;

-- Total Rows = 10,781

SELECT 
	COUNT(*)
FROM
	bmw_data;

/* ++++++++++++++++++++++++++++++++++++++++
	Data Cleaning and Validation
++++++++++++++++++++++++++++++++++++++++ */

WITH clean_data AS (
	SELECT 
		TRIM(model) AS model,
		year,
		price,
		TRIM(transmission) AS transmission,
		mileage,
		TRIM("fuelType") AS fueltype,
		tax AS tax,
		ROUND((tax::numeric / price::numeric) * 100, 2) AS tax_pct,
		mpg,
		"engineSize" AS engine_size
	FROM
		bmw_data
)
SELECT * INTO TEMP TABLE bmw
FROM clean_data;

-- Checking NULL values (Found Zero)

SELECT
	*
FROM
	bmw
WHERE
	(model IS NULL) OR (year IS NULL) OR (price IS NULL) OR (transmission IS NULL) OR
	(fueltype IS NULL) OR (tax IS NULL) OR (tax_pct IS NULL) OR (mpg IS NULL) OR (engine_size IS NULL);

/* ++++++++++++++++++++++++++++++++++++++++
	Business Questions and Insights
++++++++++++++++++++++++++++++++++++++++ */

/* ++++++++++++++++++++++++++++++++++++++++
	1. Top BMW model on each year by avg price

		[+] Z3 led briefly in the late 1990s with top spots in 1997 and 1998.

		[+] 3 Series dominated the early 2000s from 1999 through 2002.

		[+] 1 Series took over mid‑2000s onward holding the lead from 2004 to 2009.
++++++++++++++++++++++++++++++++++++++++ */

WITH avg_price_year AS (
	SELECT
		model,
		year,
		ROUND(AVG(price), 2) AS avg_price
	FROM
		bmw
	GROUP BY
		model,
		year
	ORDER BY
		avg_price,
		year
),
ranked AS (
	SELECT
		*,
		DENSE_RANK() OVER(PARTITION BY year ORDER BY avg_price) AS d_rank
	FROM
		avg_price_year
)
SELECT *
FROM ranked
WHERE
	d_rank < 2;

/* ++++++++++++++++++++++++++++++++++++++++
	2. Top 5 models with maximum mileage based on fueltype 

		[+] 3 Series (Diesel) leads with the highest total mileage.
		[+] 1 Series (Diesel) follows as the second highest.
		[+] 5 Series (Diesel) comes in third.
		[+] X1 (Diesel) holds fourth place.
		[+] 1 Series (Petrol) rounds out the top five.
++++++++++++++++++++++++++++++++++++++++ */

SELECT
	model,
	fueltype,
	SUM(mileage) AS total_mileage
FROM
	bmw
GROUP BY
	model,
	fueltype
ORDER BY
	total_mileage DESC
LIMIT 5;

/* ++++++++++++++++++++++++++++++++++++++++
	3. Top 3 models with highest tax percentage over the years

		[+] Model: 3 Series (1999) with tax of 20.42%
		[+] Model: 5 Series (2002) with tax of 20.38%
		[+] Model: 3 Series (2000) with tax of 17.42%
++++++++++++++++++++++++++++++++++++++++ */

SELECT
    model,
    year,
    tax_pct
FROM bmw
ORDER BY tax_pct DESC
LIMIT 3;

/* ++++++++++++++++++++++++++++++++++++++++
	4. Which BMW model had the highest MPG across all years?  

		[+] Model: i3 (2014–2017) at 470.8 MPG
++++++++++++++++++++++++++++++++++++++++ */

WITH highest_mpg AS (
    SELECT
        model,
        year,
        MAX(mpg) AS highest_mpg
    FROM bmw
    GROUP BY model, year
),
ranked_mpg AS (
    SELECT 
        *,
        DENSE_RANK() OVER(PARTITION BY year ORDER BY highest_mpg DESC) AS mpg_dr
    FROM highest_mpg
)
SELECT *
FROM ranked_mpg
WHERE mpg_dr = 1;

/* ++++++++++++++++++++++++++++++++++++++++
	5. Which BMW model appeared most frequently in the dataset?

		[+] Model: 3 series appears 2,443 times
++++++++++++++++++++++++++++++++++++++++ */

SELECT
	model,
	COUNT(*) AS model_count
FROM
	bmw
GROUP BY
	model
ORDER BY
	model_count DESC
