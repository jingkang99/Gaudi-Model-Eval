# this repo is for validating Gaudi GPU's basic training and inference capabilities

#dpkg --purge linux-modules-extra-5.15.0-94-generic
#apt  autoremove --purge

export HF_HOME=/sox/huggingface

export DATASET=/sox/data-ml
export SCIKIT_LEARN_DATA=$DATASET
export PYTHON_LLM_VEN=/opt/python-llm
export PYTHONPATH=/usr/lib/habanalabs:/sox/habana-intel/Model-References
export TZ='America/Los_Angeles'

export MLPERF_ROOT=/sox/mlperf
export SCRATCH_DIR=$MLPERF_ROOT/scratch
export DATASETS_DIR=$DATASET
export MLPERF_DIR=/sox/habana-intel/Model-References/MLPERF3.1/Training
export PYTORCH_BERT_DATA=$DATASET/ptbert-data
export BERT_IMPLEMENTATIONS=/sox/habana-intel/Model-References/MLPERF3.1/Training/benchmarks/bert/implementations

export PATH=/opt/habanalabs/openmpi-4.1.5/bin:$PATH
export PT_HPU_LAZY_MODE=1

export WANDB_DISABLED=true
export HF_HOME=/sox/huggingface

alias ipa="ip a | grep inet | grep metric"
alias ipp="ifconfig | grep 'inet ' | grep -v 127.0 | awk '{print \$2}'"
alias nic="ip a | grep MULTICAST"
alias nii="ip a | grep MULTICAST | awk -F: '{print \$2}'"
alias gg='git log --all --decorate --oneline --graph'
alias gg='git log --all --decorate --oneline --graph'
alias gu='git pull'
alias ga='ls -l | grep drwxr | awk "{print \$9}" | xargs -I{} grep git {}/.git/config 2>/dev/null'
alias gh='git checkout HEAD'
alias gr='grep url .git/config'
alias gq='git show | grep Date:'
alias gw='git clone --depth=1'
alias gck="/opt/habanalabs/qual/gaudi2/bin/manage_network_ifs.sh --status"
alias pws='ipmitool sdr | grep PW'
alias hl-='hl-smi -Q timestamp,index,serial,bus_id,memory.used,temperature.aip,utilization.aip,power.draw -f csv,noheader -l 10'
alias apy='source $PYTHON_LLM_VEN/bin/activate'
alias jns='jupyter notebook --ip 0.0.0.0 --port 8888 --allow-root'

alias gd='for fd in $( printf "%s\n" */ ) ; do cd $fd; printf "\e[33m____ %-40s ____\e[0m\n" `pwd` ; git pull; cd - &>/dev/null ; echo ; done'
alias gb='for fd in $( printf "%s\n" */ ) ; do cd $fd; printf "\e[33m____ %-40s --->\e[0m  " `pwd` ; git log -1 --format="%at" | xargs -I{} date -d @{} +%Y/%m/%d-%H:%M:%S; cd .. ; echo ; done 2>/dev/null'
alias gb='for fd in $( printf "%s\n" */ ) ; do cd $fd; printf "\e[33m____ %-40s --->\e[0m  " $(basename `pwd`) ; printf "%s    " `git log -1 --format="%at" | xargs -I{} date -d @{} +%Y/%m/%d-%H:%M:%S` ; grep url .git/config | head -1 | awk '\''{print $3}'\''| grep . ; cd .. ; done 2>/dev/null'

alias gf='gb | grep . | sort -k 4 -r'

alias upp='nmap -sn 172.24.189.11/27| grep 172'
alias cls="echo '' > /var/log/syslog; echo '' > /var/log/kern.log; rm -rf /var/log/habana_logs/*"

alias gov='cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor | uniq -c'
alias hkill='hl-smi | grep -A 9 Type | grep == -A 8 | grep -v == | grep -v  N/A | awk '\''{print $3}'\'' | xargs kill -9 2>/dev/null'

MLPERFROOT=/sox/Gaudi-Model-Eval

alias acd='cd /sox/habana-intel/Model-References/MLPERF3.1/Training/benchmarks'
#alias bcd="cd $MLPERFROOT/bert-perf-result/$(  ls -tr $MLPERFROOT/bert-perf-result   | tail -n 1)"
#alias rcd="cd $MLPERFROOT/resnet-perf-result/$(ls -tr $MLPERFROOT/resnet-perf-result | tail -n 1)"

alias spi='hl-smi -q | grep SPI'
alias oam='hl-smi -L | grep "CPLD Version" -B 15 | grep -P "accel|Serial|SPI|CPLD"'
alias cpld='hl-smi -q | grep "CPLD Ver"'
alias pcnt='hl-smi -Q bus_id -f csv,noheader | xargs -I % hl-smi -i % -n link | grep UP | wc -l'
alias hccl='HCCL_COMM_ID=127.0.0.1:5555 python3 run_hccl_demo.py --nranks 8 --node_id 0 --size 32m --test all_reduce --loop 1000 --ranks_per_node 8 | tee -a _hccl.log'
alias oopt="cat /sys/class/accel/accel*/device/status"
alias apth='apt list --installed | grep haba'
alias erom='hl-smi --fw-version | grep erom -A 1 | grep  gaudi'
alias SPI='hl-fw-loader -s | grep Sending -A 6 | grep -P "SPI|Sending"'
alias gdl='tail -n 1 /var/log/habana_logs/qual/*.log | grep -v == | grep .'
alias itb='strings /lib/firmware/habanalabs/gaudi*/gaudi*-agent-fw_loader-fit.itb | grep -i "Ppboot.*version " | head -n 1'

alias showlog="/sox/Gaudi-Model-Eval/rack/hl-test.sh log"
alias showcmd="/sox/Gaudi-Model-Eval/rack/hl-test.sh dry"
alias mvhllog="/sox/Gaudi-Model-Eval/rack/hl-test.sh mv"
alias renewip="dhclient -r;dhclient ens1f0;ipp"
alias defrag='dd if=/dev/zero of=/zero.file bs=1M; sync; rm /zero.file'
alias bmc='ipmitool lan print | grep -P "IP Address +: "'
alias ncc='lspci | grep -i  -P "Infiniband|Eth" | sort -k2'
alias gmu='git submodule update --recursive'
alias mem='dmidecode -t memory | grep -i "serial number"'

alias tl='tmux ls'
alias ta='tmux attach -t '
alias tp='tmux capture-pane -pt '

alias xskill="loginctl list-sessions | grep -P 'c\d+' | awk '{print \$1}' | xargs -I{} loginctl terminate-session {}"
alias gpusn="nvidia-smi -q | grep -P 'Serial.*: \d+' | awk -F':' '{print \$2}'"

RED='\033[0;31m'
YLW='\033[0;33m'
BLU='\033[0;34m'
BCY='\033[1;36m'
CYA='\033[0;36m'
NCL='\033[0m'

M_SIZE=$(echo $(grep MemTotal /proc/meminfo | awk '{print $2}')/1024/1014 + 1| bc)
CPU_TP=$(grep "model name" /proc/cpuinfo| head -n 1 |awk -F':' '{print $2}' | xargs)
CPU_CT=$(grep processor /proc/cpuinfo|wc -l)

function lsg(){
        find . -mindepth 2 -maxdepth 2 -type d -ls | grep $1
}
function dush(){
    du -h --max-depth=1 $1
}
alias dss="dush | sort -h -k 1"

function sys_info(){
        echo $M_SIZE'GB' $CPU_CT'Core' $CPU_TP | toilet -f term -F border --gay
        df -h | grep /dev/ | grep -v snap | grep -v tmpfs | sort | toilet -f term -F border --gay
}

function print_prd_banner() {
    lspci -d :1020: -nn | grep -P '\S+' > /dev/null
    if [ $? -eq 0 ]; then
        echo "    Supermicro Gaudi    " | toilet -f term -F border --gay
        sys_info

	hlsim=$(hl-smi -v|head -n 1)
        echo $hlsim | toilet -f term -F border --gay

	ifconfig | grep 'inet ' | grep -v -P '0.1\b' | awk '{print $2}' | toilet -f term -F border --gay

        return 0
    fi
    sys_info
}

function pip-show-version() {
    curl -s  https://pypi.org/pypi/${1}/json | jq  -r '.releases | keys | .[]' | sort -V
}

function pse() {
	pip list | grep $1
}

function pii() {
	pip install $1
}

function piu() {
	pip install --upgrade $@
}

function pir() {
	REQ=${1:-requirements.txt}
	awk -F"==" '{print $1}' $REQ | xargs -I{} pip install {}
}

#mkdir -p /root/.postgresql 2>/dev/null
#cp tool/root.crt /root/.postgresql/root.crt


function check_hl_qual_log(){
	SUMMARY=''
	for f in $(ls /var/log/habana_logs/qual/*.log); do
		RESULT=$(tail -n 1   $f)
		COMMDQ=$(grep \.\/hl $f)
		echo -e "$RESULT    $COMMDQ"
		if [[ $RESULT =~ "FAILED" ]]; then
			SUMMARY+="retest    ${f}    $COMMDQ\n"
		fi
	done
	echo -e "\n"${SUMMARY}
}

function fwinfo(){
	BMC=$1
	BBB=$(ipmitool lan print | grep -P "IP Address +: " | awk '{print $4}')
	if [[ -z "$BMC" ]]; then
		BMC=$BBB
	fi
	echo saa -i $BMC -u ADMIN -p ADMIN  -c GetFirmwareInventoryInfo
	saa -i $BMC -u ADMIN -p ADMIN  -c GetFirmwareInventoryInfo
}

function psnic(){
        lshw -c network -businfo > /tmp/_1
        mapfile -t aoc < <( lspci | grep Eth | awk '{print $1}' );
        for nic in "${aoc[@]}" ; do
                iface=$(grep $nic /tmp/_1 | awk '{print $2}')
                [ $? -ne 0  ] && continue
                ifconfig $iface up
                upord=$(ethtool $iface | grep "Link detected" | awk -F':' '{print $2}')
                echo -e "$nic \t $iface \t $upord"
        done
}

function mac2ip(){
	MAC=$1
	if [[ ! "$MAC" =~ ":" ]]; then
		AAA=($(echo "$MAC" | grep -o '..'))
		MAC=$(printf "%s:" "${AAA[@]}")
		MAC="${MAC:0:-1}"
	fi
	html=$(curl -s 'http://172.30.0.3/burnsum/getip.php' --data-raw mac=$MAC)
	if [[ "$html" =~ "No IP address found" ]]; then
		echo "No IP Found"
		exit 1
	fi
	echo $html| awk -F 'lease ' '{print $2}' | awk '{print $1}'
	echo $MAC
}

function get_github_star {
        url=$1
        tmpfile=$(mktemp) || exit 1
        wget -q $url -O $tmpfile
        #starcnt=$(grep "js-social-count" "$tmpfile" | awk -F'js-social-count' '{print $2}' | awk -F'>' '{print $2}' | awk -F'<' '{print $1}')
        starcnt=$(grep -oP "stargazerCount.{0,10}" "$tmpfile" | head -1 | awk -F':' '{print $2}' | awk -F',' '{print $1}')
        rm -f "$tmpfile"
        printf "  ${BLU}%8s ${BCY}★${NCL}\t%s\n" $starcnt $url
}

function github_star {
        ls -l | grep drwxr | awk "{print \$9}" | xargs -I{} grep git {}/.git/config  | awk '{print $3}' > /tmp/_url.txt
        while IFS= read -r line; do
                get_github_star "$line"
        done < "/tmp/_url.txt"
}

mdview() {
  sed -E \
    -e 's/^# (.*)/\x1b[1;34m\1\x1b[0m/' \
    -e 's/^## (.*)/\x1b[1;36m\1\x1b[0m/' \
    -e 's/^### (.*)/\x1b[1;32m\1\x1b[0m/' \
    -e 's/\*\*([^*]+)\*\*/\x1b[1m\1\x1b[0m/g' \
    -e 's/`([^`]+)`/\x1b[33m\1\x1b[0m/g' "$1" | less -R
}

export GOCACHE=/opt/go-cache
export GOPATH=/opt/go-path

alias gb='ll=$(find . -maxdepth 1 -type d -not -name "." -exec basename {} \; | awk '\''{print length, $0}'\'' | sort -nr | head -n 1 | awk '\''{print $1}'\''); for fd in $( printf "%s\n" */ ) ; do cd $fd; d=$(basename `pwd`); url=$(grep url .git/config | head -1 | awk '\''{print $3}'\''| grep .) ; printf "\e[33m____ %-${ll}s --->  %8s ★ \e[0m  " $d $(grep ${url} ../star_count.txt | sed '\''s/\x1b\[[0-9;]*m//g'\'' | awk '\''{print $1}'\''); printf "\e[36m%s\e[0m    " `git log -1 --format="%at" | xargs -I{} date -d @{} +%Y/%m/%d-%H:%M:%S` ; echo ${url} ; cd .. ; done 2>/dev/null'

alias dss="dush | sort -h -k 1"
alias gsc="github_star|tee star_count.txt;echo;sed 's/\x1b\[[0-9;]*m//g' star_count.txt | sort -h -k 1 -r"
alias gss='sed '\''s/\x1b\[[0-9;]*m//g'\'' star_count.txt | sort -h -k 1 -r | sed s#https://github.com/##g'
alias gst='gss | awk '\''{a[NR]=$0} END {n=int((NR+1)/2); for(i=1;i<=n;i++) printf "%-59s %s\n", a[i], a[i+n]}'\'' '

alias gs='gb | grep . | sort -h -k 4 -r'
alias gt='gb | grep . | sort    -k 6 -r'

