#!/bin/bash


read -p "Enter the name: " name
read -p "Love for her % : " love
if [ $name == 'Shrabu' ];
then 
	echo "She is my wife and Her name is $name"
elif [ $love -ge 90 ];
then
	echo "She is my wife and Her name is $name"
else
	echo "She is not my wife"
fi


