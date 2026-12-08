# Lesson 3: Power BI from SQL Server, your first report

▶ Watch the video: https://youtu.be/7dli5sqZiL4

- **Lesson3_View.sql**: creates the SalesDetails view that Power BI loads. Run SampleShop.sql from [lesson-02](../lesson-02) first.

You also need Power BI Desktop (free from the Microsoft Store, Windows only).

## The 5 steps

1. Run Lesson3_View.sql in SSMS. The check should show 200 rows and total sales of 82283.35.
2. In Power BI Desktop: Home, Get data, SQL Server. Server = the name you use in SSMS. Database = SampleShop. Import.
3. In the Navigator, tick SalesDetails and click Load.
4. New measure: `Total Sales = SUM(SalesDetails[Sales])`, format Currency.
5. Visuals: a card (Total Sales), a line chart (OrderMonth), a bar chart (Category), a bar chart (CustomerName, Top N filter, top 5 by Total Sales) and a slicer (City).

## Practice answers

**Top 5 products by sales**: a clustered bar chart with ProductName on the Y axis and Total Sales on the X axis. In the Filters pane, set ProductName to Top N, top 5, by Total Sales.

| Product | Total Sales ($) |
|---|---|
| Standing Desk | 12,958.00 |
| Coffee Pods (box of 100) | 12,958.00 |
| Desk Lamp | 7,826.00 |
| Office Chair | 7,719.00 |
| Printer Ink Colour | 6,972.30 |

Standing Desk and Coffee Pods tie at the top.

**Number of orders**: a new measure in a card.

```
Orders = COUNTROWS(SalesDetails)
```

It shows 200.
