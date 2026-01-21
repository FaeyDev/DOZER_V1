#!/system/bin/sh
MODDIR=${0%/*}

sleep 60
for app in $(cmd package list packages | cut -f 2 -d ":"); do
if [[ ! "$app" == "com.topjohnwu.magisk" ]] && [[ ! "$app" == "me.weishu.kernelsu" ]]; then
am set-inactive "$app" true
sleep 0.0001
echo ""
fi

done

exit 0