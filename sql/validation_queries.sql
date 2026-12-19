-- Validation queries for google_fiber_target.
-- Contact fields are STRING because the source contains the text
-- value "null", so SAFE_CAST converts them to numbers and
-- COALESCE treats nulls as 0.
-- Replace your_project with your own Google Cloud project ID.

-- 1. Row counts by market. Expected: 450 rows per market, 1,350 in total.
SELECT
  new_market,
  COUNT(*) AS row_count
FROM `your_project.google_fiber.google_fiber_target`
GROUP BY new_market
ORDER BY new_market;

-- 2. Total and average repeat callers by market.
-- Expected totals: market_1 12,647, market_2 787, market_3 6,806.
-- Expected averages: market_1 0.2790, market_2 0.1793, market_3 0.4473.
SELECT
  new_market,
  SUM(COALESCE(SAFE_CAST(contacts_n AS FLOAT64), 0)) AS initial_contacts,
  SUM(
    COALESCE(SAFE_CAST(contacts_n_1 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_2 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_3 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_4 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_5 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_6 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_7 AS FLOAT64), 0)
  ) AS total_repeat_callers,
  SUM(
    COALESCE(SAFE_CAST(contacts_n_1 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_2 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_3 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_4 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_5 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_6 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_7 AS FLOAT64), 0)
  ) / SUM(COALESCE(SAFE_CAST(contacts_n AS FLOAT64), 0)) AS average_repeat_callers
FROM `your_project.google_fiber.google_fiber_target`
GROUP BY new_market
ORDER BY new_market;

-- 3. Total repeat callers by problem type.
-- Expected: type_1 2,400, type_2 5,987, type_3 1,469,
-- type_4 131, type_5 10,253.
SELECT
  new_type,
  SUM(
    COALESCE(SAFE_CAST(contacts_n_1 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_2 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_3 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_4 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_5 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_6 AS FLOAT64), 0)
    + COALESCE(SAFE_CAST(contacts_n_7 AS FLOAT64), 0)
  ) AS total_repeat_callers
FROM `your_project.google_fiber.google_fiber_target`
GROUP BY new_type
ORDER BY new_type;
