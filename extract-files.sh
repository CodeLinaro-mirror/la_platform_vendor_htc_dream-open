#!/bin/sh

mkdir -p proprietary

adb pull /system/etc/AudioFilter.csv proprietary/AudioFilter.csv
adb pull /system/etc/AudioPara4.csv proprietary/AudioPara4.csv
adb pull /system/etc/AudioPreProcess.csv proprietary/AudioPreProcess.csv
adb pull /system/etc/firmware/brf6300.bin proprietary/brf6300.bin
adb pull /system/etc/gps.conf proprietary/gps.conf
adb pull /system/etc/wifi/Fw1251r1c.bin proprietary/Fw1251r1c.bin

adb pull /system/lib/libhtc_acoustic.so proprietary/libhtc_acoustic.so
adb pull /system/lib/libhtc_ril.so proprietary/libhtc_ril.so

adb pull /system/lib/hw/sensors.trout.so proprietary/sensors.trout.so

(cd ../common-open/akmd && ./extract-files.sh)
(cd ../prebuilt-open && ./extract-files.sh)
(cd ../../pv-open && ./extract-files.sh)
(cd ../../qcom/android-open/libopencorehw && ./extract-files.sh)
(cd ../../qcom/android-open/loc_api && ./extract-files.sh)
(cd ../../qcom/android-open/pvomx && ./extract-files.sh)
(cd ../../qcom/proprietary-open/dsp/libqcamera && ./extract-files.sh)
(cd ../../qcom/proprietary-open/dsp/mm && ./extract-files.sh)
(cd ../../qcom/proprietary-open/libaudioeq && ./extract-files.sh)
(cd ../../qcom/proprietary-open/libgps && ./extract-files.sh)
(cd ../../qcom/proprietary-open/libhgl && ./extract-files.sh)
