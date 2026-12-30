P=com.acadiandigitalstudio.bayousky
adb install -r /tmp/test.apk
adb shell 'echo "chrome --disable-fre --no-default-browser-check --no-first-run" > /data/local/tmp/chrome-command-line'
adb shell am set-debug-app --persistent com.android.chrome
adb logcat -c
adb shell am start -W -n $P/.LauncherActivity
sleep 25
adb exec-out screencap -p > output/screen1.png
adb shell dumpsys activity activities | grep -i resumed > output/activity.txt
adb logcat -d | grep -E "AndroidRuntime|FATAL|$P" | tail -60 > output/logcat.txt
true
