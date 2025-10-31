calculate_even_sum() {
    local arr=("$@")
    local sum=0
    
    for num in "${arr[@]}"; do
        if [ $((num % 2)) -eq 0 ]; then
            sum=$((sum + num))
        fi
    done
    
    echo "$sum"
}

calculate_even_sum 3 7 7 5 8 8
