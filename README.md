# Markdown Buddy: Synthetic Cafe Sales Analysis in R

A small, reproducible R project that turns six months of synthetic daily cafe
sales into monthly and product-category summaries, with a chart and clear
documentation.

> **Note:** All data in this repository is synthetic. It was generated in R with
> a fixed random seed and does not describe any real business or customer.

## Table of Contents

- [Overview](#overview)
- [Data](#data)
- [Project Structure](#project-structure)
- [Installation](#installation)
- [Example Code](#example-code)
- [Results](#results)
- [Getting Help](#getting-help)
- [License](#license)
- [AI Assistance Disclosure](#ai-assistance-disclosure)

## Overview

This project answers two simple business questions:

1. How much revenue does each cafe location bring in each month?
2. Which product categories drive the most revenue?

It was built for **BDA400 – Data Science Tools and Techniques, Assignment 1
(Markdown Buddy)** to practise documenting an R project with Markdown and
R Markdown.

| Script | What it does |
| --- | --- |
| `R/01_generate_data.R` | Creates the synthetic dataset (base R only) |
| `R/02_sales_summary.R` | Checks the data, builds the summaries, saves the chart |
| `sales_summary.Rmd` | Explains `02_sales_summary.R` step by step |

## Data

File: `data/cafe_sales_synthetic.csv` (2,172 rows, one row per day, store and
category, January 1 to June 30, 2025).

| Column | Type | Description |
| --- | --- | --- |
| `date` | Date | Day of the sale (`YYYY-MM-DD`) |
| `store` | Text | `Downtown`, `Campus` or `Plaza` |
| `product_category` | Text | `Coffee`, `Tea`, `Bakery` or `Sandwiches` |
| `units_sold` | Integer | Units sold that day |
| `unit_price` | Number | Average selling price per unit (CAD) |
| `revenue` | Number | `units_sold * unit_price` (CAD) |

## Project Structure

```text
markdown-buddy-yaser/
├── R/
│   ├── 01_generate_data.R      # creates the synthetic dataset
│   └── 02_sales_summary.R      # summary tables and chart
├── data/
│   └── cafe_sales_synthetic.csv
├── output/
│   ├── monthly_revenue.csv
│   ├── category_summary.csv
│   └── revenue_by_category.png
├── sales_summary.Rmd           # R Markdown documentation for script 02
├── Reflection.md
├── LICENSE
└── README.md
```

## Installation

You need **R 4.3 or later**. RStudio or Posit Cloud is recommended.

1. Clone or download this repository.
2. Open the project folder in RStudio (or upload it to Posit Cloud).
3. Install the packages:

```r
install.packages(c("readr", "dplyr", "ggplot2", "rmarkdown", "knitr"))
```

## Example Code

Run the scripts from the project root, in order:

```r
source("R/01_generate_data.R")   # writes data/cafe_sales_synthetic.csv
source("R/02_sales_summary.R")   # writes 3 files to output/
```

Read the results back into R:

```r
library(readr)

category_summary <- read_csv("output/category_summary.csv")
category_summary
```

Knit the documentation to HTML:

```r
rmarkdown::render("sales_summary.Rmd")
```

## Results

Total synthetic revenue for January to June 2025 was **\$501,794.69**.

| Category | Revenue | Share |
| --- | ---: | ---: |
| Coffee | \$173,622.55 | 34.6% |
| Sandwiches | \$157,549.32 | 31.4% |
| Bakery | \$111,084.33 | 22.1% |
| Tea | \$59,538.49 | 11.9% |

- **Coffee** sells the most units and brings in the most revenue.
- **Sandwiches** sell about a third as many units as coffee but come close in
  revenue because of their higher price.
- **Downtown** is the largest location (about 40% of revenue).

![Bar chart of total revenue by product category](output/revenue_by_category.png)

## Getting Help

If something does not run, first check that your working directory is the
project root (`getwd()`), because all file paths are relative to it. For other
questions, open an issue in this repository.

## License

This project is released under the [MIT License](LICENSE).

## AI Assistance Disclosure

**AI tool used:** Claude (Anthropic), model Claude Opus 5.5, used through the
Claude app.

**Main prompts:**

1. "Explain what sections a good GitHub README for an R data analysis project
   should include."
2. "Revise the sections list so it's concise and uses Markdown headers and
   bullet formatting."
3. "Check the Markdown syntax for correctness and readability."
4. "Here's a summary of my R project: [summary]. Generate a professional
   README.md file using Markdown."
5. "Add sections for Installation, Example Code, and License. Keep tone concise
   and professional."
6. "Review the Markdown for syntax errors and suggest 2 improvements for
   clarity."
7. "Here's my R script description. Suggest Markdown formatting and code block
   examples." followed by the refinement and best-practice check prompts for
   the `.Rmd` file.

**What AI produced:** the synthetic data script, the analysis script, and first
drafts of this README, `sales_summary.Rmd` and `Reflection.md`.

**Changes made after review:**

- Fixed 13 syntax issues that `markdownlint` found in the first README draft
  (missing blank lines around headings, lists and code blocks; a code block
  with no language; mixed `*` and `-` bullets).
- Added a **Getting Help** section and a short code example after comparing the
  outline with the [dplyr README](https://github.com/tidyverse/dplyr).
- Replaced the plain file list with a folder tree and added a data dictionary
  table so readers know what each column means.
- Checked every number in the Results section against the files in `output/`.
- Fixed `sales_summary.Rmd` after knitting it: the total showed as \$501,795
  instead of \$501,794.69 (`scales::dollar()` rounds by default, so I added
  `accuracy = 0.01`), and the floating table of contents hid the step
  sub-headings (set `collapsed: false`).
- Escaped dollar signs as `\$` after the preview turned text between two
  dollar amounts into a math formula (GitHub supports `$...$` math).
- Knitted `sales_summary.Rmd` and previewed this README as GitHub-flavoured
  Markdown to confirm headers, tables, code blocks and the image render.
