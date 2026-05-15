# AI Workforce Displacement Analysis (2020–2026)

A beginner-friendly **Data Cleaning & Visualization** project that explores how artificial intelligence may affect global labor markets across countries, industries, and time. The work follows a full analytics workflow—from loading raw data through cleaning, exploratory analysis, visual storytelling, and exporting a production-ready dataset.

---

## 1. Project Overview

This project analyzes **global AI-related workforce displacement** using a structured dataset spanning **2020 to 2026**. Through **Python**, **Pandas**, and visualization libraries (**Matplotlib**, **Seaborn**), the notebook documents how to:

- Inspect and understand a real-world-style dataset  
- Apply safe, repeatable **data cleaning** practices  
- Build charts that support **storytelling with data**  
- Summarize findings for non-technical readers  

The primary deliverable is an interactive Jupyter notebook (`analysis.ipynb`) plus a cleaned CSV file (`data/cleaned_data.csv`) suitable for further analysis or sharing.

> **Note:** The source file describes research-calibrated synthetic data grounded in public reports (WEF, McKinsey, OECD, etc.). Findings are best used for **learning and portfolio demonstration**, not as official labor statistics.

---

## 2. Objectives

| Objective | Description |
|-----------|-------------|
| **Load data safely** | Read CSV with correct paths and encoding handling |
| **Profile the dataset** | Shape, types, missing values, duplicates, summaries |
| **Clean data** | Standardize columns, fix dtypes, handle gaps and outliers |
| **Explore patterns** | EDA across years, countries, and industries |
| **Visualize trends** | Histograms, boxplots, heatmaps, scatter, line, and count plots |
| **Communicate insights** | Plain-language interpretation of AI workforce impact |
| **Export results** | Save `cleaned_data.csv` for reuse |

---

## 3. Dataset Description

| Property | Value |
|----------|--------|
| **File** | `data/ai_workforce_displacement_global_2020_2026.csv` |
| **Records** | 20,800 rows |
| **Features** | 23 columns |
| **Time range** | 2020 – 2026 (quarterly labels) |
| **Geography** | 80 countries |
| **Sectors** | 10 industry groups |

### Key columns

| Column | Description |
|--------|-------------|
| `country`, `iso3_code`, `region`, `income_group` | Geographic and economic context |
| `year`, `quarter`, `quarter_label` | Time dimensions |
| `industry_sector` | Industry category |
| `sector_automation_risk_score` | Automation exposure (0–1 scale) |
| `ai_adoption_index` | AI adoption intensity |
| `pct_sector_workforce_displaced` | Share of sector workforce displaced |
| `pct_sector_workforce_new_roles_created` | New roles created (%) |
| `net_workforce_change_pct` | Net change (created − displaced) |
| `ai_cited_layoff_announcements` | Layoff announcement count |
| `gdp_per_capita_usd`, `govt_ai_policy_score_1_to_10` | Economic and policy indicators |
| `data_source_notes` | Provenance and methodology notes |

---

## 4. Technologies Used

| Tool | Role |
|------|------|
| **Python 3** | Core programming language |
| **Pandas** | Data loading, cleaning, aggregation |
| **NumPy** | Numerical operations |
| **Matplotlib** | Base plotting |
| **Seaborn** | Statistical charts (distribution, correlation, categories) |
| **Plotly** | Ready for interactive charts in future extensions |
| **openpyxl** | Excel support for future exports |
| **Jupyter / VS Code** | Notebook development environment |

Dependencies are listed in `requirements.txt`. A project virtual environment (`.venv`) is recommended for reproducible runs.

---

## 5. Project Workflow

```mermaid
flowchart LR
    A[Raw CSV] --> B[Load & Validate]
    B --> C[EDA]
    C --> D[Data Cleaning]
    D --> E[Visualizations]
    E --> F[Insights & Storytelling]
    F --> G[cleaned_data.csv]
```

1. **Ingest** — Load `ai_workforce_displacement_global_2020_2026.csv` from `data/`  
2. **Explore** — Profile structure and quality  
3. **Clean** — Standardize, type-cast, impute, deduplicate, cap outliers  
4. **Analyze** — Group by year, country, and industry  
5. **Visualize** — Six chart types for pattern discovery  
6. **Export** — Write `data/cleaned_data.csv`  

All logic lives in **`analysis.ipynb`**, organized in parts with pause points between major sections.

---

## 6. Data Cleaning Steps

Cleaning produces **`df_clean`** while preserving a backup **`df_raw`**.

### Missing values

- **Numeric columns:** filled with the **median** (robust to skewed distributions).  
- **Text / categorical columns:** filled with the **mode**, or `"Unknown"` when no mode exists.  
- On this dataset, the raw file had **no missing cells**; the pipeline remains in place for real-world messy data.

### Duplicates

- Full-row duplicates removed with `drop_duplicates()`.  
- Raw data contained **0 duplicate rows**; the step ensures consistency after future merges or updates.

### Outliers

- **IQR method** (1.5 × interquartile range) applied to key metrics such as displacement %, net change %, AI adoption, automation risk, and GDP per capita.  
- Extreme values are **capped (winsorized)** rather than deleted, so row counts stay stable for time-series and group comparisons.

### Datatype corrections

- **Integers:** `record_id`, `year`, `quarter` → nullable integer types  
- **Floats:** percentages, scores, GDP, policy metrics → numeric  
- **Strings:** country, region, industry, notes → string dtype  
- **Column names:** lowercased, trimmed, spaces → underscores for consistent scripting  

### Cleaned dataset generation

The final table is saved as:

```text
data/cleaned_data.csv
```

Same schema as the cleaned notebook output (**20,800 × 23**), UTF-8 encoded, ready for dashboards, SQL loads, or Excel.

---

## 7. Exploratory Data Analysis

EDA in the notebook covers:

| Check | Purpose |
|-------|---------|
| **Shape** | Confirm row/column counts |
| **Column names** | Map variables for cleaning and plots |
| **Dtypes** | Separate numeric vs text fields |
| **Missing values** | Data quality baseline |
| **Duplicates** | Integrity check |
| **`describe()`** | Means, spreads, quartiles for numerics |

A **`require_columns()`** helper validates column names before analysis to prevent `KeyError` during grouping or plotting.

---

## 8. Visualizations Created

| Chart | What it shows |
|-------|----------------|
| **Histogram** | Distribution of `pct_sector_workforce_displaced` |
| **Boxplot** | Displacement spread across top industry sectors |
| **Heatmap** | Correlations among numeric features |
| **Scatterplot** | AI adoption index vs displacement (colored by automation risk) |
| **Line chart** | Average net workforce change % by year |
| **Countplot** | Record counts by world region |

Charts use **Seaborn** on **Matplotlib** with consistent styling (`whitegrid` theme) to support clear **data storytelling**.

---

## 9. Key Insights and Findings

### Trend over time (2020 → 2026)

Average sector displacement and AI adoption **rise steadily** each year, while average **net workforce change** becomes more negative (larger net displacement).

| Year | Avg displacement % | Avg net change % | Avg AI adoption |
|------|-------------------:|-----------------:|----------------:|
| 2020 | 2.73% | −0.94% | 0.54 |
| 2023 | 5.83% | −2.13% | 0.72 |
| 2026 | 9.00% | −3.37% | 0.82 |

*Interpretation:* In this dataset, AI exposure and measured displacement intensify over the period; net job balance in sectors trends downward on average.

### By country

Countries with the **highest average displacement %** in the sample include **Singapore**, **Denmark**, **United States**, **Finland**, and **Sweden**—often high-income, high-adoption economies in the file.

### By industry

| Rank | Industry | Avg displacement % |
|------|----------|-------------------:|
| Highest | Administrative & Clerical | ~9.2% |
| | Manufacturing & Industry | ~7.9% |
| | Retail & E-Commerce | ~7.3% |
| Lowest | Healthcare & Life Sciences | ~2.1% |
| | Education & Research | ~2.5% |

*Interpretation:* Clerical and industrial sectors show the strongest displacement signals; healthcare and education show the weakest—aligned with lower automation risk scores in many rows.

### Storytelling takeaway

The narrative is not “AI replaces everyone overnight,” but **uneven pressure**: adoption and displacement climb over time, concentrated in specific sectors and advanced economies in this synthetic global panel.

---

## 10. Challenges Faced

| Challenge | Approach |
|-----------|----------|
| **Environment / kernel mismatch** | Project `.venv` + Jupyter kernel `Data Cleaning (.venv)` |
| **Path errors in notebooks** | Relative paths from project root via `pathlib` |
| **`KeyError` on columns** | `require_columns()` guard before EDA and plots |
| **Already-clean raw data** | Defensive pipeline (impute, dedupe, IQR) for portfolio realism |
| **Readable industry charts** | Limit boxplots to top 8 sectors by volume |
| **Synthetic data caveats** | Insights framed with `data_source_notes` context |

---

## 11. Conclusion

This project demonstrates an end-to-end analytics workflow for **AI workforce displacement (2020–2026)**: responsible loading, systematic cleaning, exploratory analysis, and visualization-backed storytelling. The exported **`cleaned_data.csv`** provides a reusable artifact for further study, while the notebook serves as both documentation and a teaching tool for beginners entering data analytics.

---

## 12. Learning Outcomes

After completing this project, you should be able to:

- Set up a **Python data science environment** with virtual environments and Jupyter  
- Load and validate CSV files with **Pandas**  
- Perform structured **EDA** and interpret summary statistics  
- Apply **missing-value**, **duplicate**, and **outlier** strategies safely  
- Build **Matplotlib / Seaborn** charts that support a clear narrative  
- Group data by **year**, **country**, and **industry** to answer business-style questions  
- Export cleaned data for downstream tools  
- Communicate limitations of **synthetic / research-calibrated** datasets  

---

## 13. How to Run the Project

### Prerequisites

- Python **3.10+** installed  
- [VS Code](https://code.visualstudio.com/) or Cursor with the **Python** and **Jupyter** extensions  

### One-time setup (Windows)

Open a terminal in the project folder:

```powershell
cd "C:\Users\bvsha\OneDrive\Desktop\Data cleaning"
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\setup.ps1
```

### Run the analysis

1. **File → Open Folder** → select the `Data cleaning` folder  
2. Open **`analysis.ipynb`**  
3. Select kernel **`Data Cleaning (.venv)`** (top-right of notebook)  
4. **Kernel → Restart Kernel**  
5. **Run → Run All** (or run section by section using the pause markers)  

### Verify output

After a full run, confirm:

```text
data/cleaned_data.csv
```

exists alongside the original CSV.

Detailed troubleshooting: see **`SETUP.md`**.

---

## 14. Folder Structure

```text
Data cleaning/
├── analysis.ipynb          # Main notebook (EDA, cleaning, charts, insights)
├── README.md               # This document
├── SETUP.md                # Environment setup guide
├── requirements.txt        # Python dependencies
├── setup.ps1               # Automated Windows setup script
├── .gitignore
├── .venv/                  # Virtual environment (local, not committed)
├── .vscode/
│   ├── settings.json       # Interpreter + Jupyter defaults
│   └── extensions.json     # Recommended extensions
├── data/
│   ├── ai_workforce_displacement_global_2020_2026.csv   # Raw dataset
│   └── cleaned_data.csv    # Cleaned output (generated by notebook)
└── outputs/                # Optional exports (reports, figures)
```

---

## License & attribution

Dataset notes reference public research sources (WEF Future of Jobs, McKinsey State of AI, OECD Employment Outlook, and others) as described in the `data_source_notes` column. Use this repository for **education and portfolio purposes** unless you have separate rights to the underlying data.

---

**Author note:** For questions or extensions (Plotly dashboards, Excel reports, SQL loading), continue from `analysis.ipynb` or open an issue in your repository.
