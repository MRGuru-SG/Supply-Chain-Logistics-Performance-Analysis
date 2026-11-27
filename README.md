# Supply Chain & Logistics Performance Cockpit (End-to-End BI & SLA Analytics)

A Power BI analytics project that tracks delivery performance against SLA targets across carriers, warehouses and Indian cities, using a star schema data model and DAX-based KPIs.

> **Dataset note:** This project uses a **synthetic portfolio dataset**. All figures below come from that synthetic data. They are **not real company results**, and no real business impact is claimed.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Business Problem](#business-problem)
3. [Dataset](#dataset)
4. [Tools](#tools)
5. [Data Model](#data-model)
6. [KPIs](#kpis)
7. [Dashboard Pages](#dashboard-pages)
8. [Key Findings](#key-findings)
9. [Suggested Focus Areas](#suggested-focus-areas)
10. [Limitations](#limitations)
11. [Repository Structure](#repository-structure)
12. [Setup](#setup)
13. [Author](#author)

---

## Project Overview

This project builds an end-to-end BI solution for logistics performance reporting:

- A **star schema** data model in Power BI
- **DAX measures** for OTIF, SLA and delivery KPIs
- A **3-page Power BI dashboard** for executive, carrier/warehouse and regional analysis
- **SQL and Excel** used in the analysis

## Business Problem

Logistics teams need to know whether shipments are reaching customers on time and in full, and where delivery performance falls short of the SLA target.

This project looks at:

- Is overall delivery performance meeting the SLA target?
- How do carriers and warehouses compare on delays and OTIF?
- Which regions and cities show delivery bottlenecks?
- How does delivery performance change month to month?
- What does freight spend look like across the network?

**OTIF** (On-Time In-Full) measures the share of shipments delivered on time and complete. **SLA** is the Service Level Agreement target that performance is compared against.

## Dataset

| Item | Detail |
|---|---|
| Type | Synthetic portfolio dataset |
| Shipment records | 100,000 |
| Carriers | 8 |
| Warehouses | 12 |
| Cities | 20 (India) |

## Tools

| Category | Tools |
|---|---|
| BI and visualisation | Power BI |
| Calculations | DAX |
| Data modeling | Star schema |
| Querying | SQL |
| Spreadsheet analysis | Microsoft Excel |

## Data Model

The report is built on a **star schema**: a central shipment fact table connected to dimension tables, so that measures can be sliced by carrier, warehouse, city and time.

The full table and relationship layout is in the Power BI file (see [Repository Structure](#repository-structure)).

## KPIs

KPIs were calculated using DAX measures.

| KPI | Result |
|---|---|
| Overall OTIF | **81.20%** |
| SLA target | 85% |
| Gap to SLA target | 3.8 percentage points |
| Carrier delay rate | 15.88% |
| Average delivery time | 6.36 days |
| Total freight expenditure | â‚¹367.59M |

## Dashboard Pages

1. **Executive Overview**
2. **Carrier & Warehouse SLA Performance**
3. **Regional & Route Bottleneck Intelligence**

Analysis areas covered across the dashboard:

- OTIF and SLA performance
- Carrier delay analysis
- Warehouse performance
- Freight cost analysis
- Regional and city-level delivery bottlenecks
- Delivery status
- Monthly delivery performance

---

## Key Findings

### Overall performance

- Overall OTIF was **81.20%**, which is **3.8 percentage points below** the 85% SLA target.

### Carrier comparison

| Carrier | OTIF | Delay rate |
|---|---|---|
| Safexpress Logistics | 81.65% (highest OTIF) | 15.57% (lowest delay rate) |
| BlueDart Express | 80.70% | 16.49% |

- The difference between these two carriers is small: under 1 percentage point on delay rate and about 1 percentage point on OTIF.

### Warehouse and hub delays

| Hub | Delay rate |
|---|---|
| Dankuni Eastern Hub | 16.21% |
| Sriperumbudur Hub | 16.14% |

### City-level delays

- Bengaluru showed a delay rate of approximately **16.85%**.

### Monthly trend

- **February** and **November** recorded the lowest monthly OTIF, at **80.84%**.

---

## Suggested Focus Areas

These are areas for review based on the findings above. They are analyst suggestions, not implemented changes, and no business impact is claimed.

1. **Close the SLA gap:** OTIF is 3.8 percentage points below target, so review the biggest sources of late or incomplete deliveries first.
2. **Review carrier and hub performance:** compare BlueDart Express, Dankuni Eastern Hub and Sriperumbudur Hub with the best-performing carrier.
3. **Investigate city bottlenecks:** look into delivery routes affecting Bengaluru.
4. **Check the weaker months:** investigate why February and November showed the lowest OTIF.

## Limitations

- The dataset is **synthetic**, so the findings do not describe any real carrier, warehouse or company.
- Differences between carriers are small, so they should be read as a demonstration of the analysis method, not as strong evidence about any carrier.
- This is an academic portfolio project and has not been used in a real logistics operation.

---

## Repository Structure

supply-chain-sla-cockpit/
â”œâ”€â”€ README.md
â”œâ”€â”€ data/          # synthetic shipment dataset, if you choose to include it
â”œâ”€â”€ sql/           # SQL queries used in the analysis
â”œâ”€â”€ dashboard/     # Power BI (.pbix) file
â””â”€â”€ images/        # dashboard screenshots
```

## Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/MRGuru-SG/supply-chain-sla-cockpit.git
   ```

2. Install **Power BI Desktop** (a free download from Microsoft; it runs on Windows).
3. Open the `.pbix` file in the `dashboard/` folder.

---

## Author

**Gurubalan S**
B.E. Electronics and Communication Engineering (2026)

- LinkedIn: [linkedin.com/in/gurubalan-sekar-821888259](https://www.linkedin.com/in/gurubalan-sekar-821888259)
- GitHub: [github.com/MRGuru-SG](https://github.com/MRGuru-SG)

