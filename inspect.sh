#Script for inspecting environments in Linux Systems
#Use this to be introduced to any new Linux environment you are in (users, processes, etc)


#-------------Who is current user, who is root
echo "==Idenitity=="

echo "Current user: $(whoami)"

echo "Effective user: $(id -un)"

if [ "$(id -u)" -eq 0 ]; then
	echo "Root: yes"
else
	echo "Root: no"
fi

if sudo -n true 2>/dev/null; then
	echo "Sudo: yes (no password required right now)"
else
	echo "Sudo: unkown/no (may require password)"
fi

echo "-------------------------------"

#------------------------------------------------Other sessions
echo "===Sessions==="

echo "$(w)"
#------------------------------------------------Uptime-Stability

echo "===Uptime and Stability==="

echo "Uptime: $(uptime -p)"

echo "Load avg (1/5/15m): $(cut -d' ' -f1-3 /proc/loadavg)"

#------------------------------------------------Memory and Swap
echo "===Memory and Swap==="

free -h

#-----------------------------------------------Disk usage (TOP 3)
echo "===Disk Usage==="
df -h
#---------------------------------------------Top 3 processes by CPU usage
echo "===CPU Usage==="
ps aux --sort=-%cpu | head -n 6
#------------------------------------------------Top 3 processes by Memory usage 
echo "===Memory Usage==="
ps aux --sort=-%mem | head -n 6
echo "_____________________"

