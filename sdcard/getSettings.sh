su sh -c '
DATE=$(date +%y.%m.%d_%H%M%S)
{
  echo "\n\n\n\n# System"
  settings list system

  echo "\n\n\n\n# Secure"
  settings list secure
  
  echo "\n\n\n\n# Global"
  settings list global
  
} | tee /sdcard/Download/settings_${DATE}.conf
echo "AllDone"
clear
'
#} | tee /storage/emulated/0/.vlt/settings/settings_${DATE}.conf
clear
exit