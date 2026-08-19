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
    recent[$i]=0
done

pageFaults=0

echo
echo -e "Page\tFrames"

for ((i=0; i<n; i++))
do
    page=${pages[$i]}
    found=0

    # Check whether page is already present
    for ((j=0; j<f; j++))
    do
        if [ ${frames[$j]} -eq $page ]
        then
            found=1
            recent[$j]=$i
            break
        fi
    done

    # Page fault
    if [ $found -eq 0 ]
    then
        pageFaults=$((pageFaults + 1))
        pos=-1

        # Find empty frame
        for ((j=0; j<f; j++))
        do
            if [ ${frames[$j]} -eq -1 ]
            then
                pos=$j
                break
            fi
        done

        # Find least recently used frame
        if [ $pos -eq -1 ]
        then
            min=${recent[0]}
            pos=0

            for ((j=1; j<f; j++))
            do
                if [ ${recent[$j]} -lt $min ]
                then
                    min=${recent[$j]}
                    pos=$j
                fi
            done
        fi

        frames[$pos]=$page
        recent[$pos]=$i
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