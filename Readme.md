# Tech Layoffs Segmentation Analysis

## The Problem
Which segments of the tech market are most exposed to severe layoffs? This project takes raw event data (2,673 rows) and builds a clean data pipeline to identify high-risk industry and funding-stage combinations.

## The Pipeline
1. **Python (Pandas):** Cleaned raw CSV, handled nulls, standardized data types, and pushed to a PostgreSQL database.
2. **SQL (PostgreSQL):** Used CTEs and Window Functions to rank industries by both total volume and average severity.
3. **Power BI:** Built an interactive executive dashboard to visualize the findings.

## Key Findings
- **Hardware / Post-IPO** is the most toxic segment, averaging **2,227** layoffs per event.
- **Seed & Series A** companies average under 60 layoffs per event, proving early-stage startups cut shallower.
- Total layoffs peaked in 2023, but 2024/2025 are seeing fewer, larger "Mega Layoffs."

![Dashboard Preview](dashboard/dashboard.png)

## Read the Full Memo
[Click here to read the Executive Memo](FINDINGS.md)

## How to Reproduce
1. Clone the repo.
2. Set up a virtual environment: `python -m venv .venv`
3. Install requirements: `pip install -r requirements.txt`
4. Update database credentials in `src/clean_data.py`.
5. Run the cleaning script: `python src/clean_data.py`
6. Open the SQL files in the `sql/` folder to view the analytical queries.