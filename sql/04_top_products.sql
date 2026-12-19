/* Which products sell the most? */

SELECT stockcode,
       product_name,
       ROUND(SUM(revenue), 2) AS net_revenue,
       SUM(quantity) AS net_units
FROM sales_clean
GROUP BY stockcode, product_name
ORDER BY net_revenue DESC
LIMIT 10;
/*
 ------------------------------------------------------------------------------------------
| ID | "stockcode" |	"description"						  | "net_revenue" | "net_units" |
 ------------------------------------------------------------------------------------------
|  1 |  "22423"	   | "REGENCY CAKESTAND 3 TIER"			  | 314045.02	  | 25028       |
 ------------------------------------------------------------------------------------------
|  2 |  "85123A"   | "WHITE HANGING HEART T-LIGHT HOLDER" 	  | 251781.63	  | 91082       |
 ------------------------------------------------------------------------------------------
|  3 |  "85099B"   | "JUMBO BAG RED RETROSPOT"			      | 180512.16	  | 95963       |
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
       product_name,
       ROUND(SUM(revenue), 2) AS net_revenue,
       SUM(quantity) AS net_units
FROM sales_clean
GROUP BY stockcode, product_name
ORDER BY net_units DESC
LIMIT 10;
/*
 ---------------------------------------------------------------------------------------
| ID | "stockcode" |	         "description"           |	"net_revenue" |	"net_units"  |
 ---------------------------------------------------------------------------------------
|  1 | "84077"	  | "WORLD WAR 2 GLIDERS ASSTD DESIGNS"  |	 24083.93	  |   104435     |  
 ---------------------------------------------------------------------------------------
|  2 | "85099B"	  | "JUMBO BAG RED RETROSPOT"	          | 180512.16	  |    95963     |
 ---------------------------------------------------------------------------------------
|  3 | "21212"	  | "PACK OF 72 RETRO SPOT CAKE CASES"   |	 51275.49	  |    93774     |
 ---------------------------------------------------------------------------------------
|  4 | "85123A"	  | "WHITE HANGING HEART T-LIGHT HOLDER" |	251781.63	  |    91082     |
 ---------------------------------------------------------------------------------------
|  5 | "22197"	  | "SMALL POPCORN HOLDER"	             |   78903.62	  |    87695     |
 ---------------------------------------------------------------------------------------
|  6 | "84879"	  | "ASSORTED COLOUR BIRD ORNAMENT"	 |  128550.42	  |    79571     |
 ---------------------------------------------------------------------------------------
|  7 | "17003"	  | "BROCADE RING PURSE"	             |   14550.64	  |    69629     |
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
    SUM(t1.t10_revenue) / MAX(t2.t_revenue) * 100,
    2
) AS revenue_share_percentage
FROM top_10_revenue AS t1
CROSS JOIN total_revenue AS t2;
/*
 ----------------------------
| "revenue_share_percentage" |
 ----------------------------
|   		7.63 %			  | 
 ----------------------------

   Top 10 revenue:  1,443,503.89
Total net revenue: 18,929,085.66
*/

/*
Key Findings:
1. World War 2 Gliders lead in quantity, not revenue.
   - 104,435 net units, but only 24,083.93 net revenue (about 0.23 per unit).
   - Six of the top 10 products by units do not reach the top 10 by revenue:
     World War 2 Gliders, Pack of 72 Retrospot Cake Cases, Brocade Ring Purse,
     Pack of 60 Pink Paisley Cake Cases, 60 Teatime Fairy Cake Cases and
     Assorted Colours Silk Fan. They are low-priced items that sell in bulk.
   High sales volume does not necessarily mean high financial contribution.

2. Regency Cakestand generates the highest revenue (314,045.02) despite not
   appearing among the top 10 products by net quantity (25,028 units).
   This is about 12.55 revenue per unit, far above the low-priced bulk sellers.

3. Four products perform well in both rankings:
   - Jumbo Bag Red Retrospot: 3rd in revenue, 2nd in quantity
   - White Hanging Heart T-Light Holder: 2nd in revenue, 4th in quantity
   - Small Popcorn Holder: 8th in revenue, 5th in quantity
   - Assorted Colour Bird Ornament: 5th in revenue, 6th in quantity
   These combine high sales volume with substantial revenue.

4. Revenue is spread across many products. The top 10 products (about 0.2% of
   the 4,747 products) generate 7.63% of net revenue, and the best product
   (Regency Cakestand) is only 1.66% on its own. The remaining 92.37% comes
   from all other products, so the business does not depend on a few products.
*/
