    1  ls
    2  clear
    3  mkdir -p capstone_lab capstone_lab/docs capstone_lab/scripts captone_lab/bin capstone_lab/backup
    4  ls
    5  rm capstone_lab captone_lab
    6  rm -r -f capstone_lab captone_lab
    7  ls
    8  clear
    9  mkdir -p capstone_lab capstone_lab/docs capstone_lab/scripts capstone_lab/bin capstone_lab/backup\n
   10  ls
   11  tree capstone_lab
   12  touch capstone_lab/docs/report.txt
   13  nano capstone_lab/docs/report.txt\n
   14  cd capstone_lab/docs/
   15  ls
   16  nano report.txt
   17  cat report.txt
   18  cp report.txt ~/capstone_lab/scripts
   19  cd ..
   20  cd bin/
   21  echo "LET'S GET THE COOKING STARTED" > notes.txt
   22  cat notes.txt
   23  mv notes.txt ~/capstone_lab/backup/
   24  cd ..
   25  touch tmp_files.txt
   26  ls
   27  rm tmp_files.txt
   28  ls
   29  ls -la
   30  clear
   31  touch ./doc/secure.txt
   32  clear
   33  pwd
   34  clear
   35  touch docs/secure.txt
   36  ls
   37  cd docs
   38  ls
   39  rm secure.txt
   40  cd ..
   41  clear
   42  touch docs/secure.txt
   43  echo "ANOTHER BANGER ! " > docs/secure.txt
   44  cd docs
   45  chmod 640 secure.txt
   46  ls -l
   47  sudo chown root:root secure.txt
   48  ls -l
   49  cat secure.txt
   50  sudo chown Capstone01:Capstone01 secure.txt
   51  ls -l
   52  cat secure.txt
   53  chmod 640 secure.txt 
   54  ls -l
   55  clear
   56  sleep 300 &
   57  jobs
   58  ps aux | grep sleep
   59  fg
   60  kill 270177
   61  clear
   62  sleep 300 &
   63  jobs
   64  fg
   65  bg
   66  ps aux | grep sleep
   67  top
   68  kill 273033
   69  ps aux | grep sleep
   70  clear
   71  cd ..
   72  cd ~
   73  clear
   74  ps aux | grep [s]leep
   75  sleep 500 &
   76  jobs
   77  fg
   78  bg
   79  ps aux | grep sleep
   80  kill 279763
   81  ps aux | grep [s]leep
   82  clear
   83  tree capstone_lab > /media/sf_CYBERSEC-LABS/LINUX-CAPSTONE-LAB-REVIEW-TASK-10/evidence/02-files.txt
   84  cd capstone_lab/docs/
   85  ls -l > /media/sf_CYBERSEC-LABS/LINUX-CAPSTONE-LAB-REVIEW-TASK-10/evidence/03-permissions.txt
   86  cd ~
   87  clear
   88  ip a
   89  ss -tulnp 
   90  ps aux | grep -E 'nginx|apache|sshd'
   91  curl -I 127.0.0.1:80 ||echo "NO HTTP SERVICE"
   92  ip a
   93  ss -tulnp 
   94  ps aux | grep -E 'nginx|apache|sshd'
   95  curl -I 127.0.0.1:80 ||echo "NO HTTP SERVICE"
   96  ping -c 3 127.0.0.1"
   97  ping -c 3 127.0.0.1
   98  clear
   99  ls -la /var/log
  100  clear
  101  ls -la /var/log | grep syslog
  102  clear
  103  ls -la /var/log
  104  sudo journalctl -n 20 --no-pager
  105  sudo journalctl -b --no-pager | head -30
  106  clear
  107  sudo dmesg | tail -15
  108  echo "2026-12-29 10:15 ERROR: Failed login attempt" > capstone_lab/logs/practice.log
  109  mkdir capstone_lab/logs
  110  clear
  111  sudo dmesg | tail -15
  112  echo "2026-12-29 10:15 ERROR: Failed login attempt" > capstone_lab/logs/practice.log
  113  echo "2026-12-29 10:16 WARNING: High memory usage" >> ~/capstone_lab/logs/practice.log
  114  grep ERROR capstone_lab/logs/practice.log
  115  grep -i error capstone_lab/logs/practice.log
  116  tail -f capstone_lab/logs/practice.log
  117  bg
  118  kill tail
  119  tail -f capstone_lab/logs/practice.log
  120  clear
  121  cd /
  122  lsblk
  123  ls -ld /mnt
  124  cd ~"
  125  clear
  126  lsblk
  127  ls -ld /mnt
  128  cd ~
  129  echo "ORIGINAL CONTENT" > capstone_lab/docs/original.txt
  130  ln -s capstone_lab/docs/original.txt  capstone_lab/docs/symlink.txt
  131  ln capstone_lab/docs/original.txt capstone_lab/docs/hardlink.txt
  132  ls -li capstone_lab/docs/original.txt capstone_lab/docs/symlink.txt capstone_lab/docs/hardlink.txt
  133  mv capstone_lab/docs/original.txt capstone_lab/docs/renamed.txt
  134  cd capstone_lab/docs
  135  cat symlink.txt
  136  cat hardlink.txt
  137  clear
  138  cd ..
  139  clear
  140  df -h
  141  free -h
  142  uptime
  143  nano script/system-info.sh
  144  nano scripts/system-info.sh
  145  cd scripts
  146  ls
  147  chmod +x system-info.sh
  148  ./system-info.sh
  149  nano system-info.sh
  150  history > /media/sf_CYBERSEC-LABS/LINUX-CAPSTONE-LAB-REVIEW-TASK-10/docs
