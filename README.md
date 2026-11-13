# My Portfolio

## Author

Kate Gahlhoff

# Longitudinal Whale Issue Attention Cycle

## Description

This repository contains data processing and visualization projects examining patterns in media coverage of whale conservation issues. The projects use data from ongoing issue-attention cycle (IAC) research to practice data cleaning, transformation, and visualization in R.

## Repository Structure

The repository contains three main folders:

- `data`
  - `data/raw/` contains the original datasets used for analysis.
  - `data/processed/` contains cleaned and processed datasets saved as RDS files.
- `scripts`
  - `scripts/01_processing/` contains scripts for data cleaning and transformation.
  - `scripts/03_content/` contains scripts for exploratory data visualization.
  - `scripts/` also contains the spatial visualization script for Assignment 3.
- `results`
  - `results/img/` contains exported figures generated from the analyses.

## Project 1: Longitudinal Publication Trends

### Description

This project explores longitudinal patterns in the issue-attention cycle for North Atlantic right whales, Rice's whales, and gray whales. The data consist of preliminary annual publication counts from a larger ongoing media analysis.

### About the Data

`data/processed/tidy_publication_counts.rds` contains annual publication counts with the following variables:

- `year` — Numeric — Year of publication
- `species` — Character — Whale species represented in the publication count
- `publication_count` — Numeric — Number of publications recorded for that species and year

### Results

- `results/img/first_plot.png` — Annual publication trends by whale species.
- `results/img/second_plot.png` — Total publications across all years by species.
- `results/img/third_plot.png` — Annual publication counts by species.

## Project 2: Spatial Distribution of Whale Newspaper Coverage

### Description

This project examines the geographic distribution of sampled newspaper coverage of gray whales and North Atlantic right whales from 2010 to 2024. Newspaper publication locations were mapped to compare the geographic distribution of media coverage between the two species.

### About the Data

The analysis uses two datasets containing coded newspaper articles about gray whales and North Atlantic right whales.

Articles marked for inclusion were filtered from the original datasets and saved as processed RDS files:

- `data/processed/gray_whale_included.rds`
- `data/processed/right_whale_included.rds`

Publication names were used to assign approximate geographic coordinates based on newspaper publication cities. Article counts were aggregated by city and whale species, and the resulting data were converted into spatial objects using the `sf` package.

The visualization uses Natural Earth country boundaries as a geographic base layer.

### Results

- `results/img/whale_publication_map.png` — Comparison of newspaper publication locations for gray whales and North Atlantic right whales.

The map uses proportional circles to represent the number of included articles associated with each publication city. Circle colors distinguish broad geographic regions (Western U.S., Eastern U.S., and Canada).

Publication locations represent approximate city centers rather than precise newspaper office locations. Geographic patterns reflect the newspapers included in the sampled datasets and should not be interpreted as comprehensive measures of media coverage or public interest.

## Data Source

The data were compiled as part of ongoing issue-attention cycle research conducted with Dr. Marcus Reamer. The datasets build on previous IAC studies and examine newspaper coverage of whale science, conservation, and management.

Data used in these assignments represent components of the larger research project and are used for educational purposes in data processing and visualization.