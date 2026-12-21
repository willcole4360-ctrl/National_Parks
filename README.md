# NPS_park_Explorer


## Welcome 

to Cole and Noelle's collaboration on National Park data!

We have gathered a data set of national parks and a variety of their attributes. 
Using this, we construct an interactive map that can help users plan their trips!

To open the site, download the csvs folder, NPS_park_explorer.Rmd, and logo.png into project folder and run NPS_park_explorer.Rmd.

If interested in recreating the csvs and updating the data, set a NPS API key into your system environment and run each file in the Pulls folder. 
This will overwrite the existing data in the csvs folder.

## Data


This Flexdashboard site uses data from the [National Parks Service API](https://www.nps.gov/subjects/developer/api-documentation.htm), the [IRMAservices.nps.gov site](https://irmaservices.nps.gov/), the [Open Meteo website](https://open-meteo.com/), and the [INaturalist API.](https://api.inaturalist.org/v1/docs/).


### National Park Service API (Pulls/NPS_API.Rmd)
**csvs/park_info.csv**
- `parkCode`
- `fullName`
- `name`
- `latitude` 
- `longitude`
- `designation`
- `states`
- `description`
- `weatherInfo`

**csvs/park_images.csv** 
- `parkCode`
- `url`: 
- `title`
- `altText`
- `credit`:

### NPS visitation statistics IRMA portal
**csvs/nps_monthly_visitors.csv**
- `unit_code`
- `year`
- `1` to `12`

### Open-Meteo weather API
**csvs/nps_monthly_weather.csv**
- `park_code`
- `park_name`
- `year`
- `month`
- `avg_temp_f`
- `avg_low_f`
- `avg_high_f`
- `total_precip_in`

### iNaturalist API (Pulls/pull_inat_data.qmd)
**csvs/top_species_by_taxon.csv**
- `fullName`
- `taxon`
- `common_name`
- `n`
- `image_url`
- `citation`