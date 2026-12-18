/* Which products sell the most? */

SELECT stockcode,
	MIN(description) AS description,
	ROUND(SUM(revenue), 2) AS net_revenue,
	SUM(quantity) AS net_units
FROM sales_clean
GROUP BY stockcode
ORDER BY net_revenue DESC
LIMIT 10;
/*
 ------------------------------------------------------------------------------------------
| ID | "stockcode" |	"description"						  | "net_revenue" | "net_units" |
 ------------------------------------------------------------------------------------------
|  1 |  "22423"	   | "REGENCY CAKESTAND 3 TIER"			  | 314045.02	  | 25028       |
 ------------------------------------------------------------------------------------------
|  2 |  "85123A"   | "CREAM HANGING HEART T-LIGHT HOLDER" 	  | 248337.61	  | 90566       |
 ------------------------------------------------------------------------------------------
|  3 |  "85099B"   | "JUMBO BAG RED RETROSPOT"			      | 178400.52	  | 95544       |
 ------------------------------------------------------------------------------------------
|  4 |  "47566"	   | "PARTY BUNTING"						  | 147079.73	  | 27915       |
 ------------------------------------------------------------------------------------------
|  5 |  "84879"	   | "ASSORTED COLOUR BIRD ORNAMENT"	      | 128550.42	  | 79571       |
 ------------------------------------------------------------------------------------------
|  6 |  "22086"	   | "PAPER CHAIN KIT 50'S CHRISTMAS "	      | 116298.59	  | 34494       |
 ------------------------------------------------------------------------------------------
|  7 |  "79321"	   | "CHILLI LIGHTS"						  |  79905.13	  | 15696       |
 ------------------------------------------------------------------------------------------
|  8 |  "22197"	   | "POPCORN HOLDER"					      |  78903.62	  | 87695       |
 ------------------------------------------------------------------------------------------
|  9 |  "22386"	   | "JUMBO BAG PINK POLKADOT"			      |  75457.64     | 38955       |
 ------------------------------------------------------------------------------------------
| 10 |  "84347"	   | "ROTATING SILVER ANGELS T-LIGHT HLDR"   |  70969.95	  | 22028       |
 ------------------------------------------------------------------------------------------
*/

/*
Which products have the highest net quantity sold, regardless of their revenue?
*/
SELECT stockcode,
	MIN(description) AS description,
	ROUND(SUM(revenue), 2) AS net_revenue,
	SUM(quantity) AS net_units
FROM sales_clean
GROUP BY stockcode
ORDER BY net_units DESC
LIMIT 10;
/*
 ---------------------------------------------------------------------------------------
| ID | "stockcode" |	         "description"           |	"net_revenue" |	"net_units"  |
 ---------------------------------------------------------------------------------------
|  1 | "84077"	  | "WORLD WAR 2 GLIDERS ASSTD DESIGNS"  |	 24083.93	  |   104435     |  
 ---------------------------------------------------------------------------------------
|  2 | "85099B"	  | "JUMBO BAG RED RETROSPOT"	          | 178400.52	  |    95544     |
 ---------------------------------------------------------------------------------------
|  3 | "21212"	  | "PACK OF 72 RETRO SPOT CAKE CASES"   |	 51275.49	  |    93774     |
 ---------------------------------------------------------------------------------------
|  4 | "85123A"	  | "CREAM HANGING HEART T-LIGHT HOLDER" |	248337.61	  |    90566     |
 ---------------------------------------------------------------------------------------
|  5 | "22197"	  | "POPCORN HOLDER"	                 |   78903.62	  |    87695     |
 ---------------------------------------------------------------------------------------
|  6 | "84879"	  | "ASSORTED COLOUR BIRD ORNAMENT"	 |  128550.42	  |    79571     |
 ---------------------------------------------------------------------------------------
|  7 | "17003"	  | "BROCADE RING PURSE "	             |   14550.64	  |    69629     |
 ---------------------------------------------------------------------------------------
|  8 | "21977"	  | "PACK OF 60 PINK PAISLEY CAKE CASES" |	  27964.43	  |    55842     |
 ---------------------------------------------------------------------------------------
|  9 | "84991"	  | "60 TEATIME FAIRY CAKE CASES"	      |   26853.26	  |    53678     |
 ---------------------------------------------------------------------------------------
| 10 | "15036"	  | "ASSORTED COLOURS SILK FAN"	      |    32323.00	  |    43343     |
 ---------------------------------------------------------------------------------------
*/

/*
How much of the company's total revenue comes from its top 10 products?
*/
WITH top_10_revenue AS (
	SELECT stockcode,
	MIN(description) AS description,
	ROUND(SUM(revenue), 2) AS t10_revenue
	FROM sales_clean
	GROUP BY stockcode
	ORDER BY t10_revenue DESC
	LIMIT 10
),
total_revenue AS (
	SELECT ROUND(SUM(revenue), 2) AS t_revenue
	FROM sales_clean
)

SELECT ROUND(
	SUM(t1.t10_revenue) / MAX(t2.t_revenue) * 100 , 
	2
) AS Revenue_Share_Percentage
FROM top_10_revenue AS t1
CROSS JOIN total_revenue AS t2;
/*
 ----------------------------
| "revenue_share_percentage" |
 ----------------------------
|   		7.60 %			  | 
 ----------------------------
*/

/*
Key Findings:
1. World War 2 Gliders lead in quantity, not revenue.
	* 104,435 net units.
	* £24,083.93 net revenue.
This suggests that high sales volume doesn't necessarily mean high financial contribution.

2. Regency Cakestand generates the highest revenue despite 
not appearing among the top 10 products by net quantity, 
suggesting a relatively high revenue contribution per unit.

3. Some products perform well in both rankings.

For example, Jumbo Bag Red Retrospot ranks:
- Third in revenue.
- Second in quantity.
These products are particularly interesting because they combine high sales volume 
with substantial revenue.

4. Top 10 products contribute approximately 7.60% of total revenue,
and the remaining products contribute approximately 92.40%.

5. Products outside the top 10 collectively contribute
approximately 92.40% of total revenue. Further analysis
is needed to understand the revenue distribution
among these products.

*/
