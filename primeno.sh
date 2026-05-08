
#!bin/bash

read -p"Enter the number PID or Security token" pid stok

if [ $pid -gt 0 ] && [ $stok -gt 0 ]
then
    for (( i=2; i<=$pid; i++ ))
    do
        if [ $((pid%i)) -eq 0 ]
        then
            flag=1
        else
            echo
        fi
    done
    for (( j=2; i<=$stok; i++ ))
    do
        if [ $((stok%j)) -eq 0 ]
        then
            flag=flag+1
        else
            echo "not valid"
        fi
    done
fi

if [ $flag -eq 2 ]
then
    echo "valid pid and stok"
else
    echo "invalid pid and stok"
fi
