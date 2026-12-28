#!/system/bin/sh
# Wake aftermarket LCD sec_touchscreen after sec_ts after_init_work (~20ms) finishes.
# Triggered as a non-blocking oneshot service on twrp.modules.loaded=true.

sleep 1

i=0
while [ ! -e /sys/devices/virtual/sec/tsp/cmd ] && [ "$i" -lt 25 ]; do
    sleep 0.2 2>/dev/null || sleep 1
    i=$((i + 1))
done

if [ -e /sys/module/sec_touchscreen/parameters/report_rejected_event ]; then
    echo 1 > /sys/module/sec_touchscreen/parameters/report_rejected_event
fi

if [ -e /sys/devices/virtual/sec/tsp/cmd ]; then
    echo touch_enable_irq,1 > /sys/devices/virtual/sec/tsp/cmd
    echo set_lowpower_mode,0 > /sys/devices/virtual/sec/tsp/cmd
fi

exit 0
