#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <input KML file> <output CSV file>"
    exit 1
fi

input_file="$1"
output_file="$2"

# Write the CSV header
echo "Timestamp,Latitude,Longitude,MinSeaLevelPressure,MaxIntensity" > "$output_file"

# Extract information
timestamps=$(grep -oP "\d{4} UTC [A-Z]{3} \d{1,2}" "$input_file")
latitudes=$(grep -Eo '[0-9]+\.[0-9]+ N' "$input_file")
longitudes=$(grep -oE '[0-9]+\.[0-9]+ W' "$input_file")
pressures=$(grep -oE '[0-9]{4} mb' "$input_file")
intensities=$(grep -oE '[0-9]+ knots' "$input_file")

# Convert extracted information into arrays
readarray -t timestamps_arr <<<"$timestamps"
readarray -t latitudes_arr <<<"$latitudes"
readarray -t longitudes_arr <<<"$longitudes"
readarray -t pressures_arr <<<"$pressures"
readarray -t intensities_arr <<<"$intensities"

# Compile and write extracted information into the output CSV file
for i in "${!timestamps_arr[@]}"; do
    # Check if any required piece of information is missing
    if [ -n "${timestamps_arr[$i]}" ] && [ -n "${latitudes_arr[$i]}" ] && [ -n "${longitudes_arr[$i]}" ] && [ -n "${pressures_arr[$i]}" ] && [ -n "${intensities_arr[$i]}" ]; then
        echo "${timestamps_arr[$i]},${latitudes_arr[$i]},${longitudes_arr[$i]},${pressures_arr[$i]},${intensities_arr[$i]}" >> "$output_file"
    else
        # Optionally, break the loop if a missing value is found, as this assumes ordered and complete records are required
        break
    fi
done

echo "Extraction completed. Output saved to $output_file"

