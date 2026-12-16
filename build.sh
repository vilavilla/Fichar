#!/usr/bin/env bash
# Crea un proyecto Android mínimo (un WebView con index.html) y compila la APK.
set -euo pipefail
P=android
A=$P/app/src/main
rm -rf "$P"
mkdir -p "$A/java/es/fichar/app" "$A/assets" "$A/res/mipmap-xxxhdpi" "$A/res/values"

cp index.html "$A/assets/index.html"
cp icon.png "$A/res/mipmap-xxxhdpi/ic_launcher.png"

cat > $P/settings.gradle <<'EOF'
pluginManagement {
  repositories { google(); mavenCentral(); gradlePluginPortal() }
}
dependencyResolutionManagement {
  repositories { google(); mavenCentral() }
}
rootProject.name = "Fichar"
include ":app"
EOF

cat > $P/build.gradle <<'EOF'
plugins { id "com.android.application" version "8.5.2" apply false }
EOF

cat > $P/gradle.properties <<'EOF'
org.gradle.jvmargs=-Xmx2g
android.useAndroidX=true
EOF

cat > $P/app/build.gradle <<'EOF'
plugins { id "com.android.application" }
android {
  namespace "es.fichar.app"
  compileSdk 34
  defaultConfig {
    applicationId "es.fichar.app"
    minSdk 24
    targetSdk 34
    versionCode 1
    versionName "1.0"
  }
  compileOptions {
    sourceCompatibility JavaVersion.VERSION_17
    targetCompatibility JavaVersion.VERSION_17
  }
}
EOF

cat > $A/AndroidManifest.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
  <uses-permission android:name="android.permission.INTERNET" />
  <application
      android:label="Fichar"
      android:icon="@mipmap/ic_launcher"
      android:allowBackup="true"
      android:theme="@android:style/Theme.Material.Light.NoActionBar">
    <activity android:name=".MainActivity" android:exported="true"
        android:configChanges="orientation|screenSize|keyboardHidden">
      <intent-filter>
        <action android:name="android.intent.action.MAIN" />
        <category android:name="android.intent.category.LAUNCHER" />
      </intent-filter>
    </activity>
  </application>
</manifest>
EOF

cat > $A/java/es/fichar/app/MainActivity.java <<'EOF'
package es.fichar.app;

import android.app.Activity;
import android.os.Bundle;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

public class MainActivity extends Activity {
  private WebView web;

  @Override
  protected void onCreate(Bundle saved) {
    super.onCreate(saved);
    getWindow().setStatusBarColor(0xFFFF4A1C);
    web = new WebView(this);
    WebSettings s = web.getSettings();
    s.setJavaScriptEnabled(true);
    s.setDomStorageEnabled(true);   // guarda los fichajes (localStorage)
    s.setAllowFileAccess(true);
    web.setWebViewClient(new WebViewClient());
    setContentView(web);
    if (saved != null) web.restoreState(saved);
    else web.loadUrl("file:///android_asset/index.html");
  }

  @Override
  protected void onSaveInstanceState(Bundle out) {
    super.onSaveInstanceState(out);
    web.saveState(out);
  }

  @Override
  public void onBackPressed() {
    if (web.canGoBack()) web.goBack(); else super.onBackPressed();
  }
}
EOF

gradle -p "$P" assembleDebug --no-daemon
cp "$P/app/build/outputs/apk/debug/app-debug.apk" Fichar.apk
echo "APK lista: Fichar.apk"
