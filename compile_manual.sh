#!/bin/bash

# 🚀 Script de compilation manuelle APK sans Gradle

echo "🚀 Compilation manuelle de ton app WebView..."

# Variables
export ANDROID_HOME=$HOME/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/build-tools/30.0.3
PACKAGE_NAME="com.example.webview"
APP_NAME="WebViewApp"
BUILD_DIR="build_manual"

# Créer le dossier de build
echo "📁 Création du dossier de build..."
rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR/gen
mkdir -p $BUILD_DIR/obj
mkdir -p $BUILD_DIR/apk

# Étape 1: Générer R.java avec aapt
echo "🔧 Génération des ressources..."
$ANDROID_HOME/build-tools/30.0.3/aapt package -f -m \
    -J $BUILD_DIR/gen \
    -M app/src/main/AndroidManifest.xml \
    -S app/src/main/res \
    -I $ANDROID_HOME/platforms/android-30/android.jar

# Étape 2: Compiler les fichiers Java
echo "☕ Compilation Java..."
javac -d $BUILD_DIR/obj \
    -classpath $ANDROID_HOME/platforms/android-30/android.jar \
    -sourcepath app/src/main/java \
    $BUILD_DIR/gen/$PACKAGE_NAME/R.java \
    app/src/main/java/com/example/webview/MainActivity.java

# Étape 3: Convertir en DEX
echo "🔄 Conversion en DEX..."
$ANDROID_HOME/build-tools/30.0.3/dx --dex \
    --output=$BUILD_DIR/classes.dex \
    $BUILD_DIR/obj

# Étape 4: Créer l'APK non signé
echo "📦 Création de l'APK..."
$ANDROID_HOME/build-tools/30.0.3/aapt package -f \
    -M app/src/main/AndroidManifest.xml \
    -S app/src/main/res \
    -A app/src/main/assets \
    -I $ANDROID_HOME/platforms/android-30/android.jar \
    -F $BUILD_DIR/app-unsigned.apk

# Étape 5: Ajouter les classes DEX à l'APK
echo "➕ Ajout des classes DEX..."
cd $BUILD_DIR
$ANDROID_HOME/build-tools/30.0.3/aapt add app-unsigned.apk classes.dex
cd ..

# Étape 6: Signer l'APK (debug)
echo "🔐 Signature de l'APK..."
# Créer une clé de debug si elle n'existe pas
if [ ! -f debug.keystore ]; then
    keytool -genkey -v -keystore debug.keystore -alias androiddebugkey \
        -keyalg RSA -keysize 2048 -validity 10000 \
        -dname "CN=Android Debug,O=Android,C=US" \
        -storepass android -keypass android
fi

# Signer l'APK
$ANDROID_HOME/build-tools/30.0.3/apksigner sign \
    --ks debug.keystore \
    --ks-key-alias androiddebugkey \
    --ks-pass pass:android \
    --key-pass pass:android \
    --out $BUILD_DIR/app-debug.apk \
    $BUILD_DIR/app-unsigned.apk

# Étape 7: Optimiser l'APK
echo "⚡ Optimisation de l'APK..."
$ANDROID_HOME/build-tools/30.0.3/zipalign -f 4 \
    $BUILD_DIR/app-debug.apk \
    $BUILD_DIR/app-debug-aligned.apk

echo ""
echo "🎉 COMPILATION TERMINÉE !"
echo ""
echo "📱 Ton APK est prêt :"
echo "   📍 Fichier: $BUILD_DIR/app-debug-aligned.apk"
echo "   📏 Taille: $(du -h $BUILD_DIR/app-debug-aligned.apk | cut -f1)"
echo ""
echo "🚀 Pour installer sur ton téléphone :"
echo "   adb install -r $BUILD_DIR/app-debug-aligned.apk"
echo ""
echo "✅ Ou copie le fichier APK sur ton téléphone et installe-le manuellement !"
