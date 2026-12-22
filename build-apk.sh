#!/bin/bash
set -e
export JAVA_HOME=~/workspace/jdk17/jdk-17.0.21.1+2; export PATH=$JAVA_HOME/bin:$PATH
SDK=~/workspace/android-sdk; BT=$SDK/build-tools/34.0.0
PROJ="$(cd "$(dirname "$0")" && pwd)"; BUILD=/tmp/pdv-me-build
rm -rf $BUILD && mkdir -p $BUILD/gen $BUILD/classes $BUILD/dex
$BT/aapt2 compile --dir $PROJ/app/src/main/res -o $BUILD/res.zip
$BT/aapt2 link -o $BUILD/unsigned.apk -I $SDK/platforms/android-34/android.jar --manifest $PROJ/app/src/main/AndroidManifest.xml -A $PROJ/app/src/main/assets --java $BUILD/gen --min-sdk-version 24 --target-sdk-version 34 --version-code 4 --version-name 1.3 $BUILD/res.zip
javac -encoding UTF-8 -source 17 -target 17 -cp $SDK/platforms/android-34/android.jar -d $BUILD/classes $(find $PROJ/app/src/main/java $BUILD/gen -name '*.java') 2>/dev/null
$BT/d8 --lib $SDK/platforms/android-34/android.jar --min-api 24 --output $BUILD/dex $(find $BUILD/classes -name '*.class')
(cd $BUILD/dex && zip -q $BUILD/unsigned.apk classes.dex)
$BT/zipalign -f 4 $BUILD/unsigned.apk $BUILD/aligned.apk
KEYSTORE="${PDV_KEYSTORE:?defina PDV_KEYSTORE com o caminho da chave fora do repositorio}"
PASS="${PDV_KEYSTORE_PASS:?defina PDV_KEYSTORE_PASS no ambiente, nunca no codigo}"
OUT="${1:-$PROJ/PDV-ME-Mobile-v1.3.apk}"
$BT/apksigner sign --ks "$KEYSTORE" --ks-key-alias pdv-me --ks-pass pass:$PASS --key-pass pass:$PASS --out $OUT $BUILD/aligned.apk
$BT/apksigner verify $OUT && echo VERIFY_OK
$BT/aapt2 dump badging $OUT | head -4
ls -la $OUT; sha256sum $OUT
