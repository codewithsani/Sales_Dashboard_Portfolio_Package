# Sales Performance Dashboard

Portfolio-Projekt für eine Data-Analyst-Rolle mit **Power BI, SQL, Excel und Pandas**.

## Business-Fragen

- Wie entwickeln sich Umsatz und Gewinn über die Zeit?
- Welche Produkte liefern den höchsten Umsatz und Gewinn?
- Welche Regionen sind am stärksten?
- Wie wirken sich Rabatte auf die Profitabilität aus?

## KPI-Definitionen

- **Umsatz:** `Quantity × Unit_Price × (1 − Discount)`
- **Gewinn:** `Revenue − Total_Cost`
- **Gewinnmarge:** `Profit ÷ Revenue`
- **Bestellungen:** Anzahl eindeutiger `Order_ID`
- **Durchschnittlicher Bestellwert:** `Revenue ÷ Orders`

## Power BI Aufbau

1. `sales_data.csv` importieren und Datentypen prüfen.
2. Eine Datumstabelle erstellen und mit `Sales[Order_Date]` verbinden.
3. Measures aus `power_bi_measures.dax` anlegen.
4. KPI Cards: Umsatz, Gewinn, Marge, Bestellungen.
5. Liniendiagramm: Umsatz und Gewinn nach Monat.
6. Balkendiagramme: Top-Produkte und Regionen.
7. Slicer: Jahr, Region, Kategorie, Vertriebskanal.

## Portfolio-Erzählung

„Ich habe Transaktionsdaten mit SQL validiert, mit Pandas analysiert, KPI-Logik in Excel dokumentiert und ein interaktives Management-Dashboard in Power BI konzipiert. Der Fokus liegt auf Umsatz, Gewinn, Produktmix und regionaler Performance.“
