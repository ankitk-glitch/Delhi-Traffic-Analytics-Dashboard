# Delhi Traffic Congestion & Signal Optimization Dashboard

## Project Overview
This repository contains the data model, SQL queries, and Python analysis scripts for the **Delhi Traffic Congestion & Signal Optimization** project described in the LinkedIn post.

- **Goal**: Reduce average traffic delay by identifying congestion hotspots across 5 key corridors in Delhi.
- **Data Source**: Simulated traffic observations (2,000+ rows) combined with publicly‑available Kaggle datasets.
- **Deliverables**:
  - SQL schema & KPI queries.
  - Python script to load data, execute the queries, and export results.
  - Power BI dashboard image (mock‑up) showcasing the 5‑page report.

## Repository Structure
```
DelhiTrafficDashboard/
├── README.md                     # Project description (this file)
├── datasets/                     # Placeholder for raw CSV / Excel files
│   └── traffic_observations.csv  # Example data file (not included)
├── scripts/
│   ├── traffic_schema.sql        # Table definitions
│   └── traffic_queries.sql       # KPI queries
├── analysis.py                   # Python driver using sqlite3
└── assets/
    └── powerbi_dashboard_mockup.jpg  # Power BI dashboard image
```

## Getting Started
1. **Install dependencies**
   ```bash
   pip install pandas sqlite3
   ```
2. **Prepare data** – place the raw traffic observation file in `datasets/traffic_observations.csv`.
3. **Run the analysis**
   ```bash
   python analysis.py
   ```
   The script will create an in‑memory SQLite database, load the CSV, execute the KPI queries, and write a summary CSV (`kpi_results.csv`).

## Power BI Dashboard
![Power BI Dashboard Mockup](assets/powerbi_dashboard_mockup.jpg)

---
**Built by:** Ankit Singh (23/CS/063)
