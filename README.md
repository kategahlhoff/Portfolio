# News Media Coverage of Three Whale Species

This project uses collected data that is used to explore the Issue-Attention cycles of different whale species. Here, I look at the distribution and number of publications for the Rice's whale, gray whale, and the North Atlantic right whale between 2010 and 2025 through different visualizations. 

## Data sources


### `data/raw/long_IAC_prelim.csv`

- **Title of the dataset:** Longitudinal Issue-Attention Cycle Preliminary Data Catch
- **Source:** Data collected by Dr. Reamer and Colleagues


### `data/raw/gray_whale_2010_to_2024.csv`

- **Title of the dataset:** Gray whale Issue-Attention Cycle Data From 2010 to 2024 
- **Source:** Data collected by Dr. Reamer and Colleagues


### `data/raw/right_whale_2010_to_2024.csv`

- **Title of the dataset:** North Atlantic Right Whale Issue-Attention Cycle Data From 2010 to 2024 
- **Source:** Data collected by Dr. Reamer and Colleagues


## Repository structure and contents

- `data`: Contains the raw, processed, and output data:
  - `data/raw/long_IAC_prelim.csv`: Raw longitudinal data
  - `data/raw/gray_whale_2010_to_2024.csv`: Raw gray whale data from 2010-2024
  - `data/raw/right_whale_2010_to_2024.csv`: Raw right whale data from 2010-2024
  - `data/processed/tidy_publication_counts.rds`: Clean longitudinal data
   - `data/processed/gray_whale_included.rds`: Clean gray whale data
  - `data/processed/right_whale_included.rds`: Clean right whale data
  - `scripts`: Contains all R scripts used in this project
  - `scripts/01_processing/data_processing.R`: This file reads `data/raw/long_IAC.csv`, standardizes column names, reshapes the data from wide to long format, and exports `tidy_publication_counts.rds`
  - `scripts/03_content/exploratory_data_visualization.R`: This file reads `tidy_publication_counts.rds` and builds a plots exported in `results/img/first_plot.png`, `results/img/second_plot.png` and `results/img/third_plot.png`
  - `scripts/03_content/spatial_data_visualization.R`: This file reads `gray_whale_included.rds` and `right_whale_rds` and builds a spatial map exported in `results/img/whale_publication_map.png`,
- `results`: Contains all output: h
  - `results/img/first_plot.png`: plot of total publication across all years for all three whales
  - `results/img/second_plot.png`: plot of total publication per whale species combined across 15 years
  - `results/img/third_plot.png` : plot of annual publication counts by species per year
  - `results/img/whale_publication_map`: spatial map of  distribution of publication location for gray and right whales
  
## Final Project

[View Final Report](final_report.html)