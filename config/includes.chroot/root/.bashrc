  GNU nano 8.4                                               config/includes.chroot/etc/skel/.bashrc
#!/bin/sh

echo -e "\e[1;34m"
echo "   ████████╗██╗ ██████╗██╗  ██╗██████╗ ██╗   ██╗████████╗███████╗"
echo "   ╚══██╔══╝██║██╔════╝██║ ██╔╝██╔══██╗██║   ██║╚══██╔══╝██╔════╝"
echo "      ██║   ██║██║     █████╔╝ ██████╔╝██║   ██║   ██║   █████╗  "
echo "      ██║   ██║██║     ██╔═██╗ ██╔══██╗██║   ██║   ██║   ██╔══╝  "
echo "      ██║   ██║╚██████╗██║  ██╗██████╔╝╚██████╔╝   ██║   ███████╗"
echo "      ╚═╝   ╚═╝ ╚═════╝╚═╝  ╚═╝╚═════╝  ╚═════╝    ╚═╝   ╚══════╝"
echo -e "\e[1;36m"
echo "               T i c k B y t e   L i n u x   $DISTRIB_RELEASE"
echo "              |   Welcome back Administrator   |"
echo -e "\e[0m"


echo "┌──────────────────────────────┬──────────────────────────────────┐"
echo "│ HostName: $(hostname) │ mOS: $(lsb_release -ds 2>/dev/null || echo 'Debian Bookworm') │"
echo "├──────────────────────────────┼──────────────────────────────────┤"
echo "│ KernelVerision: $(uname -r) │ CPU: $(lscpu | grep 'Model name' | cut -f 2- -d ':' | sed 's/^ *//') │"
echo "├──────────────────────────────┼──────────────────────────────────┤"
echo "│ 内存: $(free -m | awk '/Mem/{print $3"MB/"$2"MB"}') Use │ Disk: $(df -h / | awk 'NR==2{print $4" 可用/"$2}') │"
echo "├──────────────────────────────┼──────────────────────────────────┤"
echo "│ 运行时间: $(uptime -p | sed 's/up //') │ 负载: $(uptime | awk -F'load average: ' '{print $2}') │"
echo "├──────────────────────────────┼──────────────────────────────────┤"
echo "│ IP: $(hostname -I 2>/dev/null | awk '{print $1}') │ TIME: $(date '+%Y-%m-%d %H:%M:%S') │"
echo "└──────────────────────────────┴──────────────────────────────────┘"
