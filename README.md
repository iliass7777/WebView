# 📱 Mon App WebView Android

Application Android native qui affiche un site web via WebView.

## 🚀 Compilation et Installation

### Prérequis
- Java JDK 11+ ✅ (déjà installé)
- Android SDK avec platform-tools

### Étapes de compilation

1. **Compiler l'APK :**
```bash
./gradlew assembleDebug
```

2. **Localiser l'APK généré :**
```
app/build/outputs/apk/debug/app-debug.apk
```

3. **Installer sur téléphone :**
```bash
# Activer le débogage USB sur le téléphone
# Connecter le téléphone en USB
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

## 📁 Structure du projet

```
├── app/
│   ├── src/main/
│   │   ├── AndroidManifest.xml      # Configuration de l'app
│   │   ├── java/.../MainActivity.java # Code Java principal
│   │   ├── assets/                   # Tes fichiers web
│   │   │   ├── index.html           # Page principale
│   │   │   ├── style.css            # Styles CSS
│   │   │   └── script.js            # JavaScript
│   │   └── res/values/strings.xml   # Ressources
│   └── build.gradle                 # Configuration app
├── build.gradle                     # Configuration projet
├── settings.gradle                  # Modules
└── gradle.properties               # Propriétés Gradle
```

## 🔧 Personnalisation

### Changer le contenu web
1. Modifie les fichiers dans `app/src/main/assets/`
2. Recompile : `./gradlew assembleDebug`
3. Réinstalle l'APK

### Charger une URL distante
Dans `MainActivity.java`, remplace :
```java
webView.loadUrl("file:///android_asset/index.html");
```
par :
```java
webView.loadUrl("https://ton-site.com");
```

### Changer le nom de l'app
Modifie `android:label` dans `AndroidManifest.xml`

## 🛠️ Commandes utiles

```bash
# Voir les appareils connectés
adb devices

# Voir les logs de l'app
adb logcat | grep WebView

# Désinstaller l'app
adb uninstall com.example.webview

# Nettoyer le projet
./gradlew clean
```

## 📱 Fonctionnalités incluses

✅ WebView native Android
✅ JavaScript activé
✅ Stockage local
✅ Navigation tactile
✅ Gestion du bouton retour
✅ Design responsive
✅ Permissions Internet

## 🎯 Prochaines étapes

1. Remplace le contenu d'exemple par ton vrai site
2. Teste sur différents appareils
3. Ajoute des fonctionnalités natives si besoin
4. Publie sur Google Play Store

Bon développement ! 🚀
