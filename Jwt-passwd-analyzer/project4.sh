#!/bin/bash

echo "**Password cracker**"
echo ""
echo "This cracker is usefull for JWT session key."
echo "Do You want to use this [y or n]"
read answer
if [ "$answer" = "y" ]
then
echo "Enter JWT Full session Key.(must contain header.payload.signature)"
read JWT
echo ""
echo "Under Process...."
sleep 3
echo $JWT > jwt.txt
echo ""
hashcat -m 16500 jwt.txt /usr/share/wordlists/rockyou.txt
echo ""
echo "Your session key save inside: jwt.txt"
echo "Thanks for Visiting."
else
 echo "Thanks for visiting."
fi

