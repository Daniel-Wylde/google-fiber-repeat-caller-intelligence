-- Google Fiber Repeat Caller Intelligence
-- Combine the three market tables into one target table for Tableau.
-- Replace your_project with your own Google Cloud project ID.

CREATE OR REPLACE TABLE `your_project.google_fiber.google_fiber_target` AS
SELECT *
FROM `your_project.google_fiber.market_1`

UNION ALL

SELECT *
FROM `your_project.google_fiber.market_2`

UNION ALL

SELECT *
FROM `your_project.google_fiber.market_3`;

-- Expected result: 1,350 rows in total, 450 rows per market.
-- Note: the source contact fields contain the text value "null",
-- so contacts_n to contacts_n_7 load as STRING and are cleaned
-- to numbers in Tableau before summing.
