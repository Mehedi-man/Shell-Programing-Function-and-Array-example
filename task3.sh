echo "=== Find Largest Number in Array ==="
echo -n "Enter numbers (space-separated): "
read -a arr

if [ ${#arr[@]} -eq 0 ]; then
    echo "Error: No numbers entered!"
    exit 1
fi

largest=${arr[0]}

for num in "${arr[@]}"; do

    if ! [[ "$num" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
        echo "Warning: '$num' is not a number. Skipping."
        continue
    fi

    if (( $(echo "$num > $largest" | bc -l) )); then
        largest=$num
    fi
done


echo "----------------------------------------"
echo "Array     : ${arr[*]}"
echo "Count     : ${#arr[@]}"
echo "Largest   : $largest"
echo "----------------------------------------"
