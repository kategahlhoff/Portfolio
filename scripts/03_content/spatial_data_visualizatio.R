################################################################################
# Assignment 3: Spatial Data Visualization 
################################################################################
#
# Kate Gahlhoff
# kategahlhoff@gmail.com
# 11/12/26
#
# This script processes newspaper coverage data for gray whales and North
# Atlantic right whales, assigns geographic coordinates to publication
# locations, and produces a comparative spatial visualization in R.
#
################################################################################

#Loading packages
library(tidyverse)
library(sf)
library(ggspatial)
library(rnaturalearth)
library(mapview)
mapviewOptions(basemaps = "Esri.WorldGrayCanvas")

#Load and filter raw daya to retain included articles

gray_whale <- read_csv("data/raw/gray_whale_2010_to_2024.csv")

gray_included <- gray_whale |>
  filter(Q35 == "Include")

right_whale <- read_csv("data/raw/right_whale_2010_to_2024.csv")
  

right_included <- right_whale |>
  filter(Q39...60 == "Include")

#Saving processed data
write_rds(gray_included, "data/processed/gray_whale_included.rds")

write_rds(right_included, "data/processed/right_whale_included.rds")


#Counting articles by publication and identify whale species
#Standardize publication names and counts for each species

gray_publications <- gray_included |>
  count(Q4, sort = TRUE) |>
  mutate(species = "Gray whale")

right_publications <- right_included |>
  count(Q3...3, sort = TRUE) |>
  rename(Q4 = Q3...3) |>
  mutate(species = "North Atlantic right whale",
         Q4 = if_else(Q4 == "The Wall Street Journal",
                      "Wall Street Journal", Q4))


#Combine publication counts for both species
whale_publications <- bind_rows(gray_publications, right_publications)

View(whale_publications)

# Creating a reference table of newspaper publication cities
# Locations reflect the primary publication city during 2010-2024.
#Some newspapers relocated during the study period.
newspaper_locations <- data.frame(
  Q4 = c("Los Angeles Times",
    "Vancouver Sun",
    "Anchorage Daily News",
    "USA Today",
    "San Diego Union-Tribune",
    "New York Times",
    "Washington Post",
    "San Francisco Chronicle",
    "Honolulu Star-Advertiser",
    "Wall Street Journal",
    "Boston Globe"),
  city = c("Los Angeles", "Vancouver", "Anchorage",
    "McLean", "San Diego", "New York",
    "Washington", "San Francisco", "Honolulu",
    "New York", "Boston"),
  region = c("California", "British Columbia", "Alaska",
    "Virginia", "California", "New York",
    "District of Columbia", "California", "Hawaii",
    "New York", "Massachusetts"))

newspaper_locations

# Add approximate city-center coordinates
newspaper_locations <- newspaper_locations |>
  mutate(latitude = c(34.0522, 49.2827, 61.2181, 38.9339,
      32.7157, 40.7128, 38.9072, 37.7749,
      21.3099, 40.7128, 42.3601),
    longitude = c(-118.2437, -123.1207, -149.9003, -77.1773,
      -117.1611, -74.0060, -77.0369, -122.4194,
      -157.8581, -74.0060, -71.0589))

# Add geographic content to newspaper article counts
whale_publications_geo <- whale_publications |> 
  left_join(newspaper_locations, by = "Q4")

View(whale_publications_geo)

#Categorize publication locations into broad geographic regions
whale_publications_geo <- whale_publications_geo |>
  mutate(source_region = case_when(
    region == "British Columbia" ~ "Canada",
    region == "California" | region == "Alaska" |
      region == "Hawaii" ~ "Western U.S.",
    region == "Virginia" | region == "New York" |
      region == "District of Columbia" |
      region == "Massachusetts" ~ "Eastern U.S."))


# Aggregate article counts by publication city within each whale species 
whale_cities <- whale_publications_geo |>
  group_by(species, city, region, source_region, longitude, latitude) |>
  summarize(total_articles = sum(n), .groups = "drop")

View(whale_cities)


# Convert publication cities into spatial points and loading country boundaries
whale_sf <- whale_cities |>
  st_as_sf(
    coords = c("longitude", "latitude"),
    crs = "EPSG:4326")
whale_sf

north_america <- ne_countries(continent = "North America")


# Map publication locations for both whale species
whale_map <- ggplot() +
  geom_sf(data = north_america, #add north american boundaries as base layer
          fill = "#BCCBD3",
          color = "white",
          linewidth = 0.3) +
  geom_sf(data = whale_sf,
          aes(size = total_articles, fill = source_region), #add newspaper locations as points
          shape = 21,
          color = "gray20",
          stroke = 0.5,
          alpha = 0.9) +
  scale_size_continuous(
  name = "Number of articles", #set article counts displayed in legend
  breaks = c(50, 150, 250)) +
  scale_fill_manual(name = "Publication region", #assign colors to publication region
    values = c( "Western U.S." = "hotpink",
      "Eastern U.S." = "darkblue",
      "Canada" = "orange")) +
  coord_sf(xlim = c(-165, -60), #set geographic boundaries of map
    ylim = c(15, 72)) +
  scale_x_continuous(breaks = c(-150, -120, -90), #Set longitude labels and remove extra white space
  expand = c(0,0)) +
  scale_y_continuous (expand = c(0,0)) +
  facet_wrap(~species) +
  labs(title = "Where Does Whale News Coverage Originate?", #updating labels
    subtitle = "Geographic distribution of sampled news coverage, 2010–2024",
    caption = "Sources: Gray whale and North Atlantic right whale IAC datasets. Points represent approximate newspaper publication cities. Scale varies across map.") +
  annotation_north_arrow(location = "tr", #add and adjust north arrow
  height = unit(0.5, "cm"),
  width = unit(0.5, "cm"),
  pad_x = unit(0.2, "cm"),
  pad_y = unit(0.2, "cm")) +
  annotation_scale(location = "tl") + #add scale bar
  theme_minimal() + #modify plot theme, legend, and background
  theme(legend.position = "bottom",
        legend.text = element_text(size =10),
  panel.grid.major = element_blank(),
  panel.grid.minor = element_blank(),
  panel.background = element_rect(fill = "#EDF4F7"))

whale_map

#Saving map
ggsave(plot = whale_map,
  filename = "results/img/whale_publication_map.png", width = 14, height = 7)





