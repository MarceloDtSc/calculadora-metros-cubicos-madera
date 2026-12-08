#!/bin/sh
# Compila y firma la APK. Requiere: aapt, javac, dalvik-exchange, zipalign, apksigner
# y la plataforma Android 23 (paquetes de Ubuntu: aapt apksigner zipalign dalvik-exchange libandroid-23-java).
# La llave de firma (cubicadora.jks) NO está en el repositorio: guárdala aparte.
set -e
cd "$(dirname "$0")"
J=/usr/lib/android-sdk/platforms/android-23/android.jar
KS=${KEYSTORE:-cubicadora.jks}
rm -rf obj build && mkdir -p obj build
aapt package -f -m -J build -M AndroidManifest.xml -S res -I $J
javac -nowarn --release 8 -cp $J -d obj $(find src build -name '*.java')
dalvik-exchange --dex --output=build/classes.dex obj
aapt package -f -M AndroidManifest.xml -S res -A assets -I $J -F build/un.apk
(cd build && aapt add un.apk classes.dex >/dev/null)
zipalign -f 4 build/un.apk build/al.apk
apksigner sign --ks "$KS" --out ../dist/Cubicadora-de-Palos.apk build/al.apk
echo "Listo: dist/Cubicadora-de-Palos.apk"
