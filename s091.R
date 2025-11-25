# Load required package
library(dplyr)
library(readr)

# Step 1: Read the dataset
delivery <- read_csv("Food_Delivery_Route_Efficiency_Dataset.csv")

# Step 2: Inspect the structure
glimpse(delivery)
head(delivery)

# -------------------------------
# Example 1: Sorting by a Single Variable (Ascending)
# Sort deliveries by delivery_time_min (shortest to longest)
delivery_sorted_time <- delivery |> 
  arrange(delivery_time_min)

# Check the first 5 rows—notice the shortest delivery times
head(delivery_sorted_time, 5)

# -------------------------------
# Example 2: Sorting by a Single Variable (Descending)
# Find deliveries with the longest route_length_km
delivery_sorted_route_desc <- delivery |> 
  arrange(desc(route_length_km))

# Check the first 5 rows—notice the longest routes
head(delivery_sorted_route_desc, 5)

# -------------------------------
# Example 3: Sorting by Multiple Columns
# Sort first by traffic_level (alphabetical: High, Low, Medium),
# then within each group, sort by delivery_time_min descending
delivery_multi_sort <- delivery |> 
  arrange(traffic_level, desc(delivery_time_min))

# Show first 10 rows
head(delivery_multi_sort, 10)

# -------------------------------
# Example 4: Combined Filter and Sort
# Filter for long-distance deliveries (distance_km > 10)
# then sort those results by delivery_mode (alphabetical)
long_distance_sorted <- delivery |> 
  filter(distance_km > 10) |> 
  arrange(delivery_mode)

cat("Top 5 long-distance deliveries sorted by mode:\n")
print(long_distance_sorted |> select(order_id, distance_km, delivery_mode, delivery_time_min) |> head(5))