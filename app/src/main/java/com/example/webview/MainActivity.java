package com.example.webview;

import android.app.Activity;
import android.os.Bundle;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

public class MainActivity extends Activity {
    
    private WebView webView;
    
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        
        // Créer la WebView
        webView = new WebView(this);
        
        // Configuration de la WebView
        WebSettings webSettings = webView.getSettings();
        webSettings.setJavaScriptEnabled(true);
        webSettings.setDomStorageEnabled(true);
        webSettings.setLoadWithOverviewMode(true);
        webSettings.setUseWideViewPort(true);
        webSettings.setBuiltInZoomControls(true);
        webSettings.setDisplayZoomControls(false);
        
        // Empêcher l'ouverture dans le navigateur externe
        webView.setWebViewClient(new WebViewClient());
        
        // OPTION 1: Charger un fichier local
        webView.loadUrl("file:///android_asset/index.html");
        
        // OPTION 2: Charger une URL distante (décommente la ligne suivante)
        // webView.loadUrl("https://ton-site.com");
        
        // Définir la WebView comme contenu principal
        setContentView(webView);
    }
    
    // Gérer le bouton retour
    @Override
    public void onBackPressed() {
        if (webView.canGoBack()) {
            webView.goBack();
        } else {
            super.onBackPressed();
        }
    }
}
