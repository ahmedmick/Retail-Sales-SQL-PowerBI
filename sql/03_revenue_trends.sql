-- Monthly revenue
SELECT EXTRACT(MONTH FROM invoicedate) AS month, 
	EXTRACT(YEAR FROM invoicedate) AS year,
	SUM(revenue) AS total_revenue
FROM sales_clean
WHERE invoicedate < '2011-12-01'
GROUP BY month, year
ORDER BY year, month;
/*
Note: 
Month 12 in year 2011 is removed because it's a partial month (it has 9 days only)
*/

-- Peak and Low months
SELECT EXTRACT(MONTH FROM invoicedate) AS month, 
	EXTRACT(YEAR FROM invoicedate) AS year,
	SUM(revenue) AS total_revenue
FROM sales_clean
WHERE invoicedate < '2011-12-01'
GROUP BY month, year
ORDER BY total_revenue DESC;
/*
Note: 
Month 12 in year 2011 is removed because it's a partial month (it has 9 days only)
*/

-- Peak and Low Quarters
SELECT EXTRACT(QUARTER  FROM invoicedate) AS quarter, 
	EXTRACT(YEAR FROM invoicedate) AS year,
	SUM(revenue) AS total_revenue
FROM sales_clean
WHERE invoicedate < '2011-12-01'
GROUP BY quarter, year
ORDER BY total_revenue DESC;
/*
 -------------------------------------------------------------------------
| id | "quarter" | "year" | "total_revenue" |            Notes            |
 -------------------------------------------------------------------------
|  1 |     4	 |  2010  |	   3221932.51   |                             |
 -------------------------------------------------------------------------
|  2 | 	   4  	 |  2011  |	   2488842.43   |  October and November only  |
 -------------------------------------------------------------------------
|  3 | 	   3	 |  2011  |	   2389591.74   |                             |
 -------------------------------------------------------------------------
|  4 | 	   3	 |  2010  |	   2119332.72   |                             |
 -------------------------------------------------------------------------
|  5 | 	   2	 |  2011  |	   1937211.85   |                             |
 -------------------------------------------------------------------------
|  6 | 	   2	 |  2010  |	   1913096.86   |                             |
 -------------------------------------------------------------------------
|  7 | 	   1	 |  2010  |	   1882326.24   |                             |
 -------------------------------------------------------------------------
|  8 | 	   1	 |  2011  |	   1757782.97   |                             |
 -------------------------------------------------------------------------
|  9 | 	   4	 |  2009  |	   778560.45    |      December 2009 only     |     
 -------------------------------------------------------------------------
*/

-- Comparison between 2010 and 2011 from JAN to NOV
SELECT EXTRACT(YEAR FROM invoicedate) AS year,
       SUM(revenue) AS revenue_jan_nov
FROM sales_clean
WHERE invoicedate >= '2010-01-01' AND invoicedate < '2011-12-01'
  AND EXTRACT(MONTH FROM invoicedate) <= 11
GROUP BY year
ORDER BY year;
/*
 --------------------------
|  year  | revenue_jan_nov |
 --------------------------
|  2010  |	  8378521.24   |
 --------------------------
|  2011  |	  8573428.99   |
 --------------------------
*/

-- Order count and average order value per month
SELECT EXTRACT(MONTH FROM invoicedate) AS month, 
	EXTRACT(YEAR FROM invoicedate) AS year,
	Count(DISTINCT invoice) FILTER (WHERE is_cancelled = false) AS order_count,
	Round(SUM(revenue) /
          COUNT(DISTINCT invoice) FILTER (WHERE is_cancelled = false), 2) AS average_order_value
FROM sales_clean
WHERE invoicedate < '2011-12-01'
GROUP BY month, year
ORDER BY average_order_value DESC;
/*
Note: 
Month 12 in year 2011 is removed because it's a partial month (it has 9 days only)
*/

-- Total net revenue check
SELECT
  ROUND(SUM(revenue) FILTER (WHERE invoicedate < '2011-12-01'), 2) AS dec2009_to_nov2011,
  ROUND(SUM(revenue) FILTER (WHERE invoicedate >= '2011-12-01'), 2) AS dec2011_partial,
  ROUND(SUM(revenue), 2) AS total_net_revenue
FROM sales_clean;
/*
Note:
- The quarterly totals add up from dec-2009 to nov-2011 (18,488,677.77), 
so nothing is missing or double counted.

 ----------------------------------------------------------------
| "dec2009_to_nov2011" | "dec2011_partial" | "total_net_revenue" |
 ----------------------------------------------------------------
|    18488677.77       |     440407.89     |	  18929085.66     |
 ----------------------------------------------------------------
*/

/*
Key Findings:
- Peak 3 months that give the highest revenue:
 ------------------------------
| Month : Year : total revenue |
 ------------------------------
|  11   : 2011 :   1427124.54  |
 ------------------------------
|  11   : 2010 :   1394652.86  |
 ------------------------------
|  10   : 2010 :   1069112.56  |
 ------------------------------
 
- Low 3 months that give the lowest revenue:
 ------------------------------
| Month : Year : total revenue |
 ------------------------------
|   4   : 2011 :   482153.60   |
 ------------------------------
|   2   : 2011 :   499531.02   |
 ------------------------------
|   2   : 2010 :   525351.25   |
 ------------------------------

- Jan-Nov 2011 revenue (8,573,428.99) is 2.3% higher than Jan-Nov 2010 (8,378,521.24).
December is excluded from both years because December 2011 is incomplete (9 days only).
 --------------------------
|  year  | revenue_jan_nov |
 --------------------------
|  2010  |	  8378521.24   |
 --------------------------
|  2011  |	  8573428.99   |
 --------------------------
 
- Peak months (Oct-Nov) are driven by order volume: November 2011, November 2010
  and October 2010 average about 2,570 orders per month, vs about 1,480 in the
  other months. Their average order value (GBP 476-519) is close to the
  average monthly AOV (about GBP 475), so higher order values do not explain the peaks.
  
- Average order value shows no clear seasonal pattern. It ranges from GBP 390
  (April 2011) to GBP 577 (January 2010). January has the fewest orders 
  in both years (1,049 in 2010 and 1,081 in 2011) but among 
  the highest average order values (GBP 576.58 and GBP 535.54).
  
- April 2011 is the weakest month on both measures: lowest average order value
  (GBP 390.41) and one of the lowest order counts (1,235).
  
- Q4 is the strongest quarter. Q4 2010 (GBP 3,221,932.51) is the highest, and
  Q4 2011, with only October and November, (GBP 2,488,842.43) still beats every
  Q1-Q3 quarter in both years (the best of those is Q3 2011 at GBP 2,389,591.74).

- Two years of data suggest seasonality but are not enough to prove it.
*/
