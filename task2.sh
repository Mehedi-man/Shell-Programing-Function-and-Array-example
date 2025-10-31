

echo "=== Average Calculator (No Functions) ==="


echo -n "How many numbers? "
read n


if ! [[ "$n" =~ ^[0-9]+$ ]] || [ "$n" -eq 0 ]; then
    echo "Error: Please enter a positive number!"
    exit 1
fi

echo "Enter $n numbers (space-separated):"
read -a arr


if [ ${#arr[@]} -ne $n ]; then
    echo "Error: You entered ${#arr[@]} numbers, expected $n!"
    exit 1
fi


total=0
for num in "${arr[@]}"; do
    # Optional: Skip non-numeric
    if ! [[ "$num" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
        echo "Warning: '$num' is not a valid number. Using 0."
        num=0
    fi
    total=$(echo "$total + $num" | bc -l)
done


average=$(echo "scale=2; $total / $n" | bc -l)


echo "----------------------------------------"
echo "Array     : ${arr[*]}"
echo "Count (n) : $n"
echo "Sum       : $total"
echo "Average   : $average"
echo "----------------------------------------"
