#311

library(tidycensus)
library(sf)
library(tidyverse)
library(mapgl)
library(mapview)




rcos <- read_sf("https://hub.arcgis.com/api/v3/datasets/efbff0359c3e43f190e8c35ce9fa71d6_0/downloads/data?format=geojson&spatialRefId=4326&where=1%3D1") %>% st_transform(4326)

fca <- rcos %>% filter(organization_name == 'Fairmount Civic Association') %>%  select(organization_name) 
  

t11 <- read_csv('https://phl.carto.com/api/v2/sql?filename=public_cases_fc&format=csv&skipfields=cartodb_id,the_geom,the_geom_webmercator&q=SELECT%20*%20FROM%20public_cases_fc%20WHERE%20requested_datetime%20%3E=%20%272025-01-01%27%20AND%20requested_datetime%20%3C%20%272026-01-01%27')

t11_sf <- t11 %>% filter(!is.na(lat)) %>% 
  st_as_sf(coords = c("lon","lat"),crs = 'NAD83') 


t11_fmt <- t11_sf[fca,]

t11_fmt_sm <- t11_fmt %>% slice(1:100) %>% st_as_sf()

mapview(t11_fmt_sm %>% select(service_code))

ggplot(t11_fmt)+
  geom_sf(aes(color = agency_responsible))

## li business



libusiness <- read_sf("https://phl.carto.com/api/v2/sql?q=SELECT+*+FROM+business_licenses&filename=business_licenses&format=geojson&skipfields=cartodb_id")

li_sf <- libusiness[fca,]

ggplot(li_sf)+
  geom_sf()

table(li_sf$licensetype)

limlodge <- li_sf %>% filter(licensetype=='Limited Lodging Operator')

ggplot(limlodge)+
  geom_sf()
