set -e
SDK=/tmp/sdk; BT=$SDK/build-tools/android-14; AJ=$SDK/platforms/android-34/android.jar; JH=/tmp/dl/jdk-17.0.21.1+2
cd /home/sandbox/nafas/android
rm -rf build && mkdir -p build/gen build/classes build/dex
$BT/aapt2 compile --dir res -o build/res.zip
$BT/aapt2 link -o build/base.apk -I $AJ --manifest AndroidManifest.xml -R build/res.zip --java build/gen --min-sdk-version 24 --target-sdk-version 34 -A assets --auto-add-overlay
$JH/bin/javac -encoding UTF-8 -source 17 -target 17 -nowarn -classpath $AJ -d build/classes $(find src build/gen -name "*.java")
$BT/d8 --lib $AJ --min-api 24 --output build/dex $(find build/classes -name "*.class")
cd build && cp base.apk u.apk && zip -q -j u.apk dex/classes.dex
$BT/zipalign -f 4 u.apk aligned.apk
[ -f /home/sandbox/nafas/debug.keystore ] || $JH/bin/keytool -genkeypair -v -keystore /home/sandbox/nafas/debug.keystore -storepass nafas123 -keypass nafas123 -alias nafas -keyalg RSA -keysize 2048 -validity 10950 -dname "CN=Nafas, O=Nafas, C=EG" >/dev/null 2>&1
$BT/apksigner sign --ks /home/sandbox/nafas/debug.keystore --ks-pass pass:nafas123 --key-pass pass:nafas123 --out /home/sandbox/nafas/nafas.apk aligned.apk
$BT/apksigner verify /home/sandbox/nafas/nafas.apk && echo SIGNED_OK
$BT/aapt2 dump badging /home/sandbox/nafas/nafas.apk | head -5
ls -la /home/sandbox/nafas/nafas.apk
