#!/bin/bash
p=/opt/121225-ptm/oleg
mkdir -p $p
for i in {1..10}
do
    echo "$i. CT: $(date +%H:%M:%S) Proc: $(ps -e | wc -l)"
    sleep 5 # Changing this value you decreasing or increasing time interval for loop exucution
done
cat /proc/cpuinfo > $p/cpu_info.txt
echo "Your version Linux with NAME: $(cat /etc/os-release | grep "PRETTY_NAME")"
echo "Your version Linux without NAME: $(cat /etc/os-release | grep "PRETTY_NAME" | cut -d '"' -f 2)"
for i in {50..100}
do
    touch $p/file$i.txt
done
echo "All done!"
