#!/bin/bash

# 🚀 Script de compilation simple pour WebView App

echo "🚀 Compilation simple de ton app WebView..."

# Configuration
export ANDROID_HOME=$HOME/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/build-tools/30.0.3

# Vérifier que les outils existent
if [ ! -f "$ANDROID_HOME/build-tools/30.0.3/aapt" ]; then
    echo "❌ Erreur: aapt non trouvé dans $ANDROID_HOME/build-tools/30.0.3/"
    echo "💡 Assure-toi que Android SDK est bien installé"
    exit 1
fi

# Nettoyer et créer les dossiers
echo "🧹 Nettoyage..."
rm -rf build_simple
mkdir -p build_simple/{gen,obj,apk}

# Créer une icône simple si elle n'existe pas
if [ ! -f "app/src/main/res/mipmap-mdpi/ic_launcher.png" ]; then
    echo "🎨 Création d'une icône simple..."
    mkdir -p app/src/main/res/mipmap-mdpi
    # Créer un PNG 1x1 transparent
    printf '\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x00\x01\x00\x00\x00\x01\x08\x06\x00\x00\x00\x1f\x15\xc4\x89\x00\x00\x00\nIDATx\x9cc\x00\x01\x00\x00\x05\x00\x01\r\n-\xdb\x00\x00\x00\x00IEND\xaeB`\x82' > app/src/main/res/mipmap-mdpi/ic_launcher.png
fi

# Étape 1: Générer les ressources
echo "🔧 Génération des ressources..."
$ANDROID_HOME/build-tools/30.0.3/aapt package -f -m \
    -J build_simple/gen \
    -M app/src/main/AndroidManifest.xml \
    -S app/src/main/res \
    -I $ANDROID_HOME/platforms/android-30/android.jar

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la génération des ressources"
    exit 1
fi

# Vérifier que R.java a été généré
if [ ! -f "build_simple/gen/com/example/webview/R.java" ]; then
    echo "❌ Erreur: R.java n'a pas été généré"
    echo "📁 Contenu de build_simple/gen:"
    find build_simple/gen -type f
    exit 1
fi

echo "✅ R.java généré avec succès"

# Étape 2: Compiler Java
echo "☕ Compilation Java..."
javac -source 8 -target 8 -d build_simple/obj \
    -classpath $ANDROID_HOME/platforms/android-30/android.jar \
    -sourcepath app/src/main/java \
    build_simple/gen/com/example/webview/R.java \
    app/src/main/java/com/example/webview/MainActivity.java

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la compilation Java"
    exit 1
fi

echo "✅ Compilation Java réussie"

# Étape 3: Créer DEX
echo "🔄 Création du fichier DEX..."
$ANDROID_HOME/build-tools/30.0.3/dx --dex \
    --output=build_simple/classes.dex \
    build_simple/obj

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la création du DEX"
    exit 1
fi

echo "✅ Fichier DEX créé"

# Étape 4: Créer APK
echo "📦 Création de l'APK..."
$ANDROID_HOME/build-tools/30.0.3/aapt package -f \
    -M app/src/main/AndroidManifest.xml \
    -S app/src/main/res \
    -A app/src/main/assets \
    -I $ANDROID_HOME/platforms/android-30/android.jar \
    -F build_simple/app-unsigned.apk

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la création de l'APK"
    exit 1
fi

# Étape 5: Ajouter DEX à l'APK
echo "➕ Ajout du DEX à l'APK..."
cd build_simple
$ANDROID_HOME/build-tools/30.0.3/aapt add app-unsigned.apk classes.dex
cd ..

# Étape 6: Signer l'APK
echo "🔐 Signature de l'APK..."
if [ ! -f "debug.keystore" ]; then
    echo "🔑 Création de la clé de debug..."
    keytool -genkey -v -keystore debug.keystore -alias androiddebugkey \
        -keyalg RSA -keysize 2048 -validity 10000 \
        -dname "CN=Android Debug,O=Android,C=US" \
        -storepass android -keypass android
fi

$ANDROID_HOME/build-tools/30.0.3/apksigner sign \
    --ks debug.keystore \
    --ks-key-alias androiddebugkey \
    --ks-pass pass:android \
    --key-pass pass:android \
    --out build_simple/app-debug.apk \
    build_simple/app-unsigned.apk

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la signature"
    exit 1
fi

# Étape 7: Aligner l'APK
echo "⚡ Alignement de l'APK..."
$ANDROID_HOME/build-tools/30.0.3/zipalign -f 4 \
    build_simple/app-debug.apk \
    build_simple/app-final.apk

echo ""
echo "🎉 COMPILATION RÉUSSIE !"
echo ""
echo "📱 Ton APK WebView est prêt :"
echo "   📍 Fichier: build_simple/app-final.apk"
echo "   📏 Taille: $(du -h build_simple/app-final.apk | cut -f1)"
echo ""
echo "🚀 Pour installer sur ton téléphone :"
echo "   1. Connecte ton téléphone en USB"
echo "   2. Active le débogage USB"
echo "   3. Exécute: adb install -r build_simple/app-final.apk"
echo ""
echo "📱 Ou copie le fichier APK sur ton téléphone et installe-le manuellement !"
echo ""
echo "✅ Ton site web est maintenant une app Android native ! 🎊"
