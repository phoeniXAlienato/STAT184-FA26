# Homework 3 - Reproducing plots and exploring real spatial data


required <- c('ggplot2', 'dplyr', 'tidyr', 'readr', 'sf')
missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing) > 0) stop('Install required packages: ', paste(missing, collapse = ', '))
library(ggplot2)
library(dplyr)
library(tidyr)
library(readr)
library(sf)

dir.create('HW3_outputs', showWarnings = FALSE)
out <- function(x) file.path('HW3_outputs', x)
save_plot <- function(name, p, width = 9, height = 6) {
  ggsave(out(paste0(name, '.png')), plot = p, width = width, height = height, dpi = 220)
}

# Problem 1 - Use both full datasets as required
vehicles <- ggplot2::mpg
gems <- ggplot2::diamonds

# Problem 1A - Color groups appear separately in each drive-type facet
# The smooth layer inherits the panel-specific subset even though color is mapped only to points
p_a <- ggplot(vehicles, aes(x = displ, y = hwy)) +
  geom_point(aes(color = drv), alpha = 0.65, size = 1.8) +
  geom_smooth(method = 'lm', se = FALSE, color = '#3775d6', linewidth = 0.9) +
  facet_wrap(~ drv, nrow = 1) +
  scale_color_manual(values = c('4' = '#f17878', 'f' = '#32b957', 'r' = '#6395ef')) +
  labs(title = 'Engine size and highway fuel economy by drive type',
       x = 'Engine displacement (litres)', y = 'Highway fuel economy (mpg)', color = 'drv') +
  theme_bw()
print(p_a)
save_plot('p_a', p_a, width = 11, height = 4.2)

# Explanation 1A
# Each facet contains only one drive type and the smoother fits that facet's data
# Faceting therefore produces three separate fitted lines without needing a color mapping in geom_smooth

# Problem 1B - Counts and within-drive-type proportions
cyl_colors <- c('4' = '#F15B58', '5' = '#7AA71A', '6' = '#24B3BD', '8' = '#B656FA')
p_b_count <- ggplot(vehicles, aes(x = drv, fill = factor(cyl))) +
  geom_bar() +
  scale_fill_manual(values = cyl_colors) +
  labs(title = 'Cylinder counts by drive type', x = 'drv', y = 'count', fill = 'factor(cyl)') +
  theme_bw()
print(p_b_count)
save_plot('p_b_count', p_b_count, width = 6, height = 5)

p_b_prop <- ggplot(vehicles, aes(x = drv, fill = factor(cyl))) +
  geom_bar(position = 'fill') +
  scale_fill_manual(values = cyl_colors) +
  labs(title = 'Cylinder proportions within drive type',
       x = 'drv', y = 'Proportion within drive type', fill = 'factor(cyl)') +
  theme_bw()
print(p_b_prop)
save_plot('p_b_prop', p_b_prop, width = 6, height = 5)

# Explanation 1B
# Position fill rescales each drive-type bar to height 1 regardless of its original number of cars
# Equal heights show equal total proportions, not equal sample sizes

# Problem 1C - The PDF says smaller table without defining a filter
# This explicit and reproducible choice keeps diamonds with carat at most 2
small_gems <- gems %>% filter(!is.na(carat), carat <= 2)
retained_n <- nrow(small_gems)
excluded_n <- nrow(gems) - retained_n
cat('Problem 1C retained:', retained_n, 'excluded:', excluded_n, '\n')
write_csv(tibble(original_n = nrow(gems), retained_n = retained_n,
                 excluded_n = excluded_n, filter = 'nonmissing carat <= 2'),
          out('histogram_record_counts.csv'))

carat_xlim <- c(0, 2.1)
p_fine <- ggplot(small_gems, aes(x = carat)) +
  geom_histogram(binwidth = 0.01, boundary = 0, closed = 'right', fill = '#438EAF', color = 'white', linewidth = 0.15) +
  coord_cartesian(xlim = carat_xlim) +
  labs(title = 'Diamond carat histogram - bin width 0.01',
       x = 'Carat', y = 'Count') + theme_bw()
p_coarse <- ggplot(small_gems, aes(x = carat)) +
  geom_histogram(binwidth = 0.5, boundary = 0, closed = 'right', fill = '#438EAF', color = 'white') +
  coord_cartesian(xlim = carat_xlim) +
  labs(title = 'Diamond carat histogram - bin width 0.5',
       x = 'Carat', y = 'Count') + theme_bw()
print(p_fine)
print(p_coarse)
save_plot('p_fine', p_fine, width = 8, height = 5)
save_plot('p_coarse', p_coarse, width = 8, height = 5)

carat_counts <- gems %>%
  filter(carat %in% c(0.99, 1.00)) %>%
  count(carat, name = 'n_diamonds') %>%
  arrange(carat)
print(carat_counts)
write_csv(carat_counts, out('carat_099_100_counts.csv'))

# Explanation 1C
# Narrow bins reveal strong heaping at convenient sizes such as exactly 1 carat
# The jump from 0.99 to 1.00 carat is much easier to see than in the 0.5 carat bins

# Problems 2 and 3 - Chicago public libraries and Chicago community areas
# Source 1: https://data.cityofchicago.org/d/x8fc-8rcq
# Source 2: https://data.cityofchicago.org/d/igwz-8jzy
# Download complete datasets and preserve the raw files unchanged
# Socrata GeoJSON query uses limit 50000 to avoid first-page truncation
sources <- tibble(
  dataset = c('Chicago public libraries', 'Chicago community areas'),
  publisher = c('City of Chicago / Chicago Public Library', 'City of Chicago'),
  source_page = c('https://data.cityofchicago.org/d/x8fc-8rcq',
                  'https://data.cityofchicago.org/d/igwz-8jzy'),
  download_url = c('https://data.cityofchicago.org/resource/x8fc-8rcq.geojson?$limit=50000',
                   'https://data.cityofchicago.org/resource/igwz-8jzy.geojson?$limit=50000'),
  access_date = as.character(Sys.Date()),
  license_note = c('See City of Chicago data portal terms of use',
                   'See City of Chicago data portal terms of use')
)
write_csv(sources, out('data_sources.csv'))

raw_sites_file <- out('libraries_raw.geojson')
raw_areas_file <- out('community_areas_raw.geojson')
if (!file.exists(raw_sites_file)) {
  download.file(sources$download_url[1], raw_sites_file, mode = 'wb', quiet = FALSE)
}
if (!file.exists(raw_areas_file)) {
  download.file(sources$download_url[2], raw_areas_file, mode = 'wb', quiet = FALSE)
}

raw_sites <- st_read(raw_sites_file, quiet = TRUE)
raw_areas <- st_read(raw_areas_file, quiet = TRUE)
cat('Raw libraries:', nrow(raw_sites), 'raw areas:', nrow(raw_areas), '\n')
if (any(c(nrow(raw_sites) < 20, nrow(raw_areas) < 5))) stop('Download is incomplete or has too few records')

# Map schema variations defensively, without inventing names or coordinates
pick_col <- function(data, possible) {
  found <- intersect(possible, names(data))
  if (!length(found)) stop('Missing required column: ', paste(possible, collapse = '/'),
                           ' - Available: ', paste(names(data), collapse = ', '))
  found[1]
}
name_col <- pick_col(raw_sites, c('branch', 'branch_', 'site_name', 'name'))
area_id_col <- pick_col(raw_areas, c('area_numbe', 'area_num_1', 'area_num', 'community_area', 'area'))
area_name_col <- pick_col(raw_areas, c('community', 'name', 'community_area_name'))

# Work with actual point geometry supplied by the downloaded dataset
if (is.na(st_crs(raw_sites))) stop('Source facility geometry has no coordinate reference system')
if (is.na(st_crs(raw_areas))) stop('Source boundaries have no coordinate reference system')
if (!all(as.character(st_geometry_type(raw_sites)) %in% c('POINT', 'MULTIPOINT'))) {
  stop('Facility download does not contain usable point geometry; obtain the official geographic export')
}
if (!all(as.character(st_geometry_type(raw_areas)) %in% c('POLYGON', 'MULTIPOLYGON'))) {
  stop('Boundary download must contain polygons')
}

# EPSG 26916 is NAD83 / UTM zone 16N with meter units and is appropriate for Chicago
sites_start <- raw_sites %>%
  mutate(site_id = paste0('CPL_', row_number()),
         facility_name = as.character(.data[[name_col]]))
coords_wgs84 <- st_coordinates(st_transform(sites_start, 4326))
sites_start$longitude <- coords_wgs84[, 1]
sites_start$latitude <- coords_wgs84[, 2]

invalid_coord <- rowSums(cbind(
  is.na(sites_start$latitude), is.na(sites_start$longitude),
  !is.finite(sites_start$latitude), !is.finite(sites_start$longitude),
  sites_start$latitude < 41, sites_start$latitude > 43,
  sites_start$longitude < -89, sites_start$longitude > -87
), na.rm = TRUE) > 0
missing_name <- rowSums(cbind(
  is.na(sites_start$facility_name), trimws(sites_start$facility_name) == ''
), na.rm = TRUE) > 0
invalid_geom <- st_is_empty(sites_start)
removed <- rowSums(cbind(invalid_coord, missing_name, invalid_geom), na.rm = TRUE) > 0

sites_audit <- st_drop_geometry(sites_start) %>%
  transmute(site_id, facility_name, longitude, latitude,
            removed = removed,
            reason = case_when(invalid_coord ~ 'missing or out-of-area coordinates',
                               invalid_geom ~ 'empty geometry',
                               missing_name ~ 'missing facility name',
                               TRUE ~ 'retained'))
write_csv(sites_audit, out('site_cleaning_audit.csv'))

# Keep shared coordinates as distinct facilities and preserve their unique identifiers
sites_m <- sites_start[!removed, ] %>%
  select(site_id, facility_name, longitude, latitude) %>%
  st_transform(26916)
xy_key <- paste(round(sites_m$longitude, 7), round(sites_m$latitude, 7))
shared_coordinate_records <- sum(duplicated(xy_key))
cat('Sites retained:', nrow(sites_m), 'removed:', sum(removed),
    'additional records sharing coordinates:', shared_coordinate_records, '\n')
if (nrow(sites_m) < 20) stop('Need at least 20 usable facilities')
st_write(sites_m, out('sites_m.gpkg'), delete_dsn = TRUE, quiet = TRUE)

# Prepare valid community-area boundaries with unique identifiers
areas_start <- raw_areas %>%
  mutate(district_id = as.character(.data[[area_id_col]]),
         district_name = as.character(.data[[area_name_col]]))
areas_invalid_before <- sum(!st_is_valid(areas_start), na.rm = TRUE)
areas_m <- areas_start %>%
  st_make_valid() %>%
  st_transform(26916) %>%
  select(district_id, district_name)
areas_m <- areas_m[!st_is_empty(areas_m) &
                     !is.na(areas_m$district_id) &
                     !duplicated(areas_m$district_id), ]
areas_m$area_km2 <- as.numeric(st_area(areas_m)) / 1e6
if (any(rowSums(cbind(!is.finite(areas_m$area_km2), areas_m$area_km2 <= 0)) > 0)) stop('All area sizes must be positive')
cat('Invalid boundary shapes before repair:', areas_invalid_before,
    'valid area records:', nrow(areas_m), '\n')
st_write(areas_m, out('areas_m.gpkg'), delete_dsn = TRUE, quiet = TRUE)

# Problem 2 - Union buffer zones before calculating area to count overlap only once
buffer_500 <- st_union(st_buffer(sites_m, dist = 500))
buffer_1000 <- st_union(st_buffer(sites_m, dist = 1000))
buffer_summary <- tibble(
  radius_m = c(500, 1000),
  union_area_km2 = c(as.numeric(st_area(buffer_500)),
                     as.numeric(st_area(buffer_1000))) / 1e6
)
stopifnot(buffer_summary$union_area_km2[2] >= buffer_summary$union_area_km2[1])
print(buffer_summary)
write_csv(buffer_summary, out('buffer_summary.csv'))
st_write(st_sf(radius_m = 500, geometry = buffer_500),
         out('buffer_500_m.gpkg'), delete_dsn = TRUE, quiet = TRUE)
st_write(st_sf(radius_m = 1000, geometry = buffer_1000),
         out('buffer_1000_m.gpkg'), delete_dsn = TRUE, quiet = TRUE)

caption_sources <- paste0('Source: City of Chicago open data - Accessed ', Sys.Date(),
                          ' - NAD83 / UTM zone 16N')
p_sites <- ggplot() +
  geom_sf(data = areas_m, fill = 'grey97', color = 'grey65', linewidth = 0.2) +
  geom_sf(data = sites_m, aes(color = 'Public library'), size = 1.4, alpha = 0.9) +
  scale_color_manual(values = c('Public library' = '#147BA2'), name = 'Sites') +
  labs(title = 'Chicago public library locations', caption = caption_sources) +
  theme_bw()
print(p_sites)
save_plot('p_sites', p_sites, width = 10, height = 9)

p_buffers <- ggplot() +
  geom_sf(data = areas_m, fill = 'grey97', color = 'grey65', linewidth = 0.2) +
  geom_sf(data = st_sf(geometry = buffer_500), aes(fill = 'Within 500 m'),
          color = NA, alpha = 0.5) +
  geom_sf(data = sites_m, aes(color = 'Library'), size = 1.1) +
  scale_fill_manual(values = c('Within 500 m' = '#5FA9B3'), name = 'Coverage') +
  scale_color_manual(values = c('Library' = '#A52E31'), name = 'Sites') +
  labs(title = 'Combined 500 m buffer area around Chicago libraries',
       caption = paste0(caption_sources, ' - Buffers include area outside city boundary')) +
  theme_bw()
print(p_buffers)
save_plot('p_buffers', p_buffers, width = 10, height = 9)

# Problem 3 - Count only facilities matched to exactly one polygon
matches <- st_intersects(sites_m, areas_m)
site_match_audit <- tibble(
  site_id = sites_m$site_id,
  facility_name = sites_m$facility_name,
  n_area_matches = lengths(matches),
  assigned_district_id = vapply(matches, function(ix) {
    if (length(ix) == 1) areas_m$district_id[ix] else NA_character_
  }, character(1))
)
write_csv(site_match_audit, out('site_match_audit.csv'))
cat('Sites with 0, 1, multiple area matches:',
    sum(site_match_audit$n_area_matches == 0),
    sum(site_match_audit$n_area_matches == 1),
    sum(site_match_audit$n_area_matches > 1), '\n')
print(site_match_audit %>% filter(n_area_matches != 1))

assigned_counts <- site_match_audit %>%
  filter(n_area_matches == 1) %>%
  count(assigned_district_id, name = 'n_sites')
district_counts <- areas_m %>%
  st_drop_geometry() %>%
  select(district_id, district_name, area_km2) %>%
  left_join(assigned_counts, by = c('district_id' = 'assigned_district_id')) %>%
  mutate(n_sites = coalesce(n_sites, 0L),
         sites_per_km2 = n_sites / area_km2) %>%
  select(district_id, district_name, n_sites, area_km2, sites_per_km2)
stopifnot(sum(district_counts$n_sites) == sum(site_match_audit$n_area_matches == 1))
write_csv(district_counts, out('district_counts.csv'))
print(as_tibble(district_counts) %>% arrange(desc(n_sites)), n = Inf)

areas_plot <- areas_m %>% left_join(district_counts %>%
  select(district_id, n_sites, sites_per_km2), by = 'district_id')
unassigned <- sum(site_match_audit$n_area_matches != 1)
map_caption <- paste0(caption_sources, ' - Unassigned or ambiguous sites: ', unassigned)
map_extent <- st_bbox(areas_m)

p_count <- ggplot(areas_plot) +
  geom_sf(aes(fill = n_sites), color = 'white', linewidth = 0.2) +
  coord_sf(xlim = c(map_extent['xmin'], map_extent['xmax']),
           ylim = c(map_extent['ymin'], map_extent['ymax']), expand = FALSE) +
  scale_fill_gradient(low = '#EDF4F7', high = '#136B8A', na.value = 'grey70',
                      name = 'Libraries') +
  labs(title = 'Libraries per Chicago community area', caption = map_caption) +
  theme_bw()
print(p_count)
save_plot('p_count', p_count, width = 10, height = 9)

p_density <- ggplot(areas_plot) +
  geom_sf(aes(fill = sites_per_km2), color = 'white', linewidth = 0.2) +
  coord_sf(xlim = c(map_extent['xmin'], map_extent['xmax']),
           ylim = c(map_extent['ymin'], map_extent['ymax']), expand = FALSE) +
  scale_fill_gradient(low = '#EDF4F7', high = '#9C3D79', na.value = 'grey70',
                      name = 'Libraries / km²') +
  labs(title = 'Library density by Chicago community area', caption = map_caption) +
  theme_bw()
print(p_density)
save_plot('p_density', p_density, width = 10, height = 9)

# Interpretation - High raw counts need not mean high site density
# Dividing by community area in square kilometers changes the ranking when area sizes differ
# Both maps retain communities with zero libraries and distinguish zeros from missing values
cat('Top five by count\n')
print(district_counts %>% arrange(desc(n_sites)) %>% head(5))
cat('Top five by density\n')
print(district_counts %>% arrange(desc(sites_per_km2)) %>% head(5))
cat('All outputs saved in HW3_outputs\n')
