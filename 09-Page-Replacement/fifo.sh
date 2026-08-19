#!/bin/bash

echo "Enter number of pages:"
read n

echo "Enter page reference string:"
read -a pages

echo "Enter number of frames:"
read f

for ((i=0; i<f; i++))
do
    frames[$i]=-1
done

index=0
pageFaults=0

echo
echo -e "Page\tFrames"

for ((i=0; i<n; i++))
do
    page=${pages[$i]}
    found=0

    for ((j=0; j<f; j++))
    do
        if [ ${frames[$j]} -eq $page ]
        then
            found=1
            break
        fi
    done

    if [ $found -eq 0 ]
    then
        frames[$index]=$page
        index=$(( (index + 1) % f ))
        pageFaults=$((pageFaults + 1))
    fi

    echo -n -e "$page\t"

    for ((j=0; j<f; j++))
    do
        if [ ${frames[$j]} -eq -1 ]
        then
            echo -n "- "
        else
            echo -n "${frames[$j]} "
        fi
    done

    echo
done

echo
echo "Total Page Faults = $pageFaults"