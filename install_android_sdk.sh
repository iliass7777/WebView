#!/bin/bash

# 🚀 Script d'installation Android SDK pour compiler ton app WebView

echo "🚀 Installation d'Android SDK..."

# Créer le dossier Android SDK
mkdir -p $HOME/android-sdk
cd $HOME/android-sdk

# Télécharger Android SDK Command Line Tools
echo "📥 Téléchargement des outils Android SDK..."
wget -q https://dl.google.com/android/repository/commandlinetools-linux-8512546_latest.zip

# Extraire
echo "📦 Extraction..."
unzip -q commandlinetools-linux-8512546_latest.zip
mkdir -p cmdline-tools/latest
mv cmdline-tools/* cmdline-tools/latest/ 2>/dev/null || true

# Configurer les variables d'environnement
echo "⚙️ Configuration des variables d'environnement..."
export ANDROID_HOME=$HOME/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export PATH=$PATH:$ANDROID_HOME/platform-tools

# Ajouter au .bashrc pour persistance
echo "export ANDROID_HOME=$HOME/android-sdk" >> $HOME/.bashrc
echo "export PATH=\$PATH:\$ANDROID_HOME/cmdline-tools/latest/bin" >> $HOME/.bashrc
echo "export PATH=\$PATH:\$ANDROID_HOME/platform-tools" >> $HOME/.bashrc

# Accepter les licences
echo "📜 Acceptation des licences..."
yes | $ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager --licenses

# Installer les composants nécessaires
echo "📱 Installation des composants Android..."
$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager "platform-tools"
$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager "platforms;android-30"
$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager "build-tools;30.0.3"

echo "✅ Android SDK installé avec succès !"
echo ""
echo "🔄 Redémarre ton terminal ou exécute :"
echo "source ~/.bashrc"
echo ""
echo "🚀 Puis compile ton app avec :"
echo "cd /home/iliass2/Desktop/webView"
echo "gradle assembleDebug"
