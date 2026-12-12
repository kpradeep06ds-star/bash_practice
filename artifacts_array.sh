#!/bin/bash      
       
# Define arrays for each cargo bay's inventory                
forward_bay=()
midship_bay=()
aft_bay=()
forward_bay+=("1. Space Suits", "2. Oxygen Tanks", "3. Repair Kits")   
midship_bay+=("1. Food Suppliers", "2. Water Containers", "3. Medical Equipment")
aft_bay+=("1. Space Parts", "2. Fuel Cells", "3. Scientific Instruments")      
       
# Check if an argument is provided
if [ $# -eq 0 ]; then         
    echo "Please specify a cargo bay: forward, midship, or aft"       
    exit 1       
fi     
       
# Display inventory based on the argument                     
if [ "$1" = "forward" ]; then 
    for i in  "${foward_bay[@]}"; do
        echo "$i"
    done
elif [ "$1" = "midship" ]; then   
    for j in "${midship_bay[@]}"; do
        echo "$j"
    done
elif [ "$1" = "aft" ]; then   
    for k in "${aft_bay[@]}"; do
        echo "$k"
    done
else   
    echo "Invalid cargo bay. Choose forward, midship, or aft."
    exit 1       
fi 

