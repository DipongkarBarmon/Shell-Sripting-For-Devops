#!/bin/bash

 
 sum=0

 for i in {1..10}
 do
   sum=$((sum + $i))
 done

echo "Sum of first 10 natural numbers is: $sum"
 

num=1

while [ $num -le 10 ]
do
  echo "$num"
  num=$((num + 1))
done


