// Script JavaScript pour l'app WebView

// Fonction de test JavaScript
function testJavaScript() {
    alert('🎉 JavaScript fonctionne parfaitement dans ton app !');
    
    // Ajouter un effet visuel
    const button = event.target;
    button.style.background = 'linear-gradient(135deg, #28a745 0%, #20c997 100%)';
    button.textContent = '✅ Test réussi !';
    
    setTimeout(() => {
        button.style.background = 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)';
        button.textContent = 'Test JavaScript';
    }, 2000);
}

// Fonction d'information
function showInfo() {
    const info = `
📱 Informations sur ton app WebView :

✅ Plateforme : Android
✅ WebView : Activée
✅ JavaScript : Fonctionnel
✅ CSS : Responsive
✅ Stockage local : Disponible

🚀 Pour personnaliser :
1. Remplace les fichiers dans assets/
2. Modifie index.html, style.css, script.js
3. Recompile avec : ./gradlew assembleDebug
4. Réinstalle l'APK

💡 Astuce : Tu peux aussi charger une URL distante
en modifiant MainActivity.java !
    `;
    
    alert(info);
}

// Fonction pour détecter le type d'appareil
function detectDevice() {
    const userAgent = navigator.userAgent;
    if (/Android/i.test(userAgent)) {
        console.log('📱 App lancée sur Android');
        return 'Android';
    }
    return 'Autre';
}

// Initialisation quand la page est chargée
document.addEventListener('DOMContentLoaded', function() {
    console.log('🚀 App WebView initialisée !');
    console.log('📱 Appareil détecté :', detectDevice());
    
    // Ajouter un effet de chargement
    const cards = document.querySelectorAll('.card');
    cards.forEach((card, index) => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(30px)';
        
        setTimeout(() => {
            card.style.transition = 'all 0.6s ease';
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, index * 200);
    });
});

// Fonction pour gérer le stockage local
function saveData(key, value) {
    try {
        localStorage.setItem(key, JSON.stringify(value));
        console.log('💾 Données sauvegardées :', key);
    } catch (e) {
        console.error('❌ Erreur de sauvegarde :', e);
    }
}

function loadData(key) {
    try {
        const data = localStorage.getItem(key);
        return data ? JSON.parse(data) : null;
    } catch (e) {
        console.error('❌ Erreur de chargement :', e);
        return null;
    }
}

// Exemple d'utilisation du stockage
function testStorage() {
    const testData = {
        timestamp: new Date().toISOString(),
        message: 'Test de stockage local'
    };
    
    saveData('test', testData);
    const loaded = loadData('test');
    
    if (loaded) {
        alert('✅ Stockage local fonctionnel !\n\n' + 
              'Données sauvegardées :\n' + 
              JSON.stringify(loaded, null, 2));
    }
}

// Ajouter des événements tactiles pour mobile
document.addEventListener('touchstart', function(e) {
    // Gérer les événements tactiles si nécessaire
}, { passive: true });

// Fonction pour afficher les informations de l'appareil
function showDeviceInfo() {
    const info = {
        userAgent: navigator.userAgent,
        language: navigator.language,
        platform: navigator.platform,
        screenWidth: screen.width,
        screenHeight: screen.height,
        windowWidth: window.innerWidth,
        windowHeight: window.innerHeight
    };
    
    console.log('📱 Informations de l\'appareil :', info);
    return info;
}
