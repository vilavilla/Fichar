#!/usr/bin/env bash
# Crea un proyecto Android (WebView con index.html + widget "Fichar") y compila la APK.
set -euo pipefail
P=android
A=$P/app/src/main
J=$A/java/es/fichar/app
rm -rf "$P"
mkdir -p "$J" "$A/assets" "$A/res/mipmap-xxxhdpi" "$A/res/layout" "$A/res/xml" "$A/res/drawable"

cp index.html "$A/assets/index.html"
cp icon.png "$A/res/mipmap-xxxhdpi/ic_launcher.png"

# Clave fija: así las próximas versiones se instalan encima sin perder datos.
echo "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" | base64 -d > $P/fichar.keystore

cat > $P/settings.gradle <<'EOF2'
pluginManagement {
  repositories { google(); mavenCentral(); gradlePluginPortal() }
}
dependencyResolutionManagement {
  repositories { google(); mavenCentral() }
}
rootProject.name = "Fichar"
include ":app"
EOF2

cat > $P/build.gradle <<'EOF2'
plugins { id "com.android.application" version "8.5.2" apply false }
EOF2

cat > $P/gradle.properties <<'EOF2'
org.gradle.jvmargs=-Xmx2g
android.useAndroidX=true
EOF2

cat > $P/app/build.gradle <<'EOF2'
plugins { id "com.android.application" }
android {
  namespace "es.fichar.app"
  compileSdk 34
  defaultConfig {
    applicationId "es.fichar.app"
    minSdk 24
    targetSdk 34
    versionCode 2
    versionName "2.0"
  }
  signingConfigs {
    fija {
      storeFile file("../fichar.keystore")
      storePassword "fichar123"
      keyAlias "fichar"
      keyPassword "fichar123"
    }
  }
  buildTypes {
    debug { signingConfig signingConfigs.fija }
  }
  compileOptions {
    sourceCompatibility JavaVersion.VERSION_17
    targetCompatibility JavaVersion.VERSION_17
  }
}
EOF2

cat > $A/AndroidManifest.xml <<'EOF2'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
  <uses-permission android:name="android.permission.INTERNET" />
  <application
      android:label="Fichar"
      android:icon="@mipmap/ic_launcher"
      android:allowBackup="true"
      android:theme="@android:style/Theme.Material.Light.NoActionBar">
    <activity android:name=".MainActivity" android:exported="true"
        android:launchMode="singleTask"
        android:configChanges="orientation|screenSize|keyboardHidden">
      <intent-filter>
        <action android:name="android.intent.action.MAIN" />
        <category android:name="android.intent.category.LAUNCHER" />
      </intent-filter>
    </activity>
    <receiver android:name=".FicharWidget" android:exported="true" android:label="Fichar">
      <intent-filter>
        <action android:name="android.appwidget.action.APPWIDGET_UPDATE" />
      </intent-filter>
      <meta-data android:name="android.appwidget.provider" android:resource="@xml/widget_info" />
    </receiver>
  </application>
</manifest>
EOF2

cat > $A/res/xml/widget_info.xml <<'EOF2'
<?xml version="1.0" encoding="utf-8"?>
<appwidget-provider xmlns:android="http://schemas.android.com/apk/res/android"
    android:minWidth="110dp"
    android:minHeight="50dp"
    android:targetCellWidth="2"
    android:targetCellHeight="1"
    android:updatePeriodMillis="0"
    android:initialLayout="@layout/widget"
    android:resizeMode="horizontal|vertical"
    android:widgetCategory="home_screen" />
EOF2

cat > $A/res/drawable/bg_glass.xml <<'EOF2'
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android">
  <solid android:color="#00000000" /><corners android:radius="22dp" />
</shape>
EOF2

cat > $A/res/layout/widget.xml <<'EOF2'
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/root"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="horizontal"
    android:gravity="center_vertical"
    android:paddingStart="16dp"
    android:paddingEnd="12dp"
    android:background="@drawable/bg_glass">
  <TextView android:id="@+id/dot"
      android:layout_width="wrap_content" android:layout_height="wrap_content"
      android:text="●" android:textSize="16sp" android:textColor="#FFFF4A1C"
      android:layout_marginEnd="10dp" />
  <LinearLayout android:layout_width="0dp" android:layout_height="wrap_content"
      android:layout_weight="1" android:orientation="vertical">
    <TextView android:id="@+id/title"
        android:layout_width="wrap_content" android:layout_height="wrap_content"
        android:text="Fichar entrada" android:textColor="#FFFFFF"
        android:textSize="17sp" android:textStyle="bold" android:maxLines="1"
        android:shadowColor="#80000000" android:shadowRadius="3" android:shadowDy="1" />
    <TextView android:id="@+id/sub"
        android:layout_width="wrap_content" android:layout_height="wrap_content"
        android:text="Toca para fichar" android:textColor="#E6FFFFFF"
        android:textSize="13sp" android:maxLines="1"
        android:shadowColor="#80000000" android:shadowRadius="3" android:shadowDy="1" />
  </LinearLayout>
</LinearLayout>
EOF2

cat > $J/FicharWidget.java <<'EOF2'
package es.fichar.app;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.widget.RemoteViews;
import android.widget.Toast;
import org.json.JSONArray;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public class FicharWidget extends AppWidgetProvider {
  static final String ACTION = "es.fichar.app.FICHAR";

  static SharedPreferences prefs(Context c) { return c.getSharedPreferences("fichar", Context.MODE_PRIVATE); }
  static String today() { return new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(new Date()); }

  // Estado de hoy: si el último día guardado no es hoy, se empieza fuera.
  static boolean isOpen(SharedPreferences p) { return today().equals(p.getString("day", "")) && p.getBoolean("open", false); }

  @Override
  public void onUpdate(Context c, AppWidgetManager m, int[] ids) { refresh(c); }

  @Override
  public void onReceive(Context c, Intent i) {
    super.onReceive(c, i);
    if (ACTION.equals(i.getAction())) mark(c);
  }

  static void mark(Context c) {
    SharedPreferences p = prefs(c);
    Date now = new Date();
    String day = new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(now);
    String hm = new SimpleDateFormat("HH:mm", Locale.US).format(now); // sin segundos, como SAP
    boolean open = isOpen(p);
    if (day.equals(p.getString("day", "")) && hm.equals(p.getString("last", ""))) {
      Toast.makeText(c, "Ya has fichado a las " + hm + ". Espera un minuto.", Toast.LENGTH_SHORT).show();
      return;
    }
    String kind = open ? "out" : "in";
    try {
      JSONArray a = new JSONArray(p.getString("pending", "[]"));
      a.put(day + " " + hm + " " + kind);
      p.edit().putString("pending", a.toString()).putString("day", day)
          .putBoolean("open", !open).putString("last", hm).apply();
    } catch (Exception e) { return; }
    Toast.makeText(c, (open ? "Salida " : "Entrada ") + hm, Toast.LENGTH_SHORT).show();
    refresh(c);
  }

  static void refresh(Context c) {
    SharedPreferences p = prefs(c);
    boolean open = isOpen(p);
    boolean hoy = today().equals(p.getString("day", ""));
    String last = p.getString("last", "");
    RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.widget);
    v.setTextViewText(R.id.title, open ? "Fichar salida" : "Fichar entrada");
    v.setTextViewText(R.id.sub, !hoy || last.isEmpty() ? "Toca para fichar" : (open ? "Dentro desde " + last : "Salida " + last));
    v.setTextColor(R.id.dot, open ? 0xFF5DCAA5 : 0xFFFF4A1C); // rojo fuera, verde dentro
    Intent i = new Intent(c, FicharWidget.class).setAction(ACTION);
    PendingIntent pi = PendingIntent.getBroadcast(c, 0, i, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    v.setOnClickPendingIntent(R.id.root, pi);
    AppWidgetManager m = AppWidgetManager.getInstance(c);
    m.updateAppWidget(new ComponentName(c, FicharWidget.class), v);
  }
}
EOF2

cat > $J/MainActivity.java <<'EOF2'
package es.fichar.app;

import android.app.Activity;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.webkit.JavascriptInterface;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

public class MainActivity extends Activity {
  private WebView web;

  // Puente entre la página y el widget.
  class Puente {
    @JavascriptInterface
    public String takePending() {
      SharedPreferences p = FicharWidget.prefs(MainActivity.this);
      String s = p.getString("pending", "[]");
      p.edit().putString("pending", "[]").apply();
      return s;
    }
    @JavascriptInterface
    public void setState(String day, boolean open, String last) {
      FicharWidget.prefs(MainActivity.this).edit().putString("day", day)
          .putBoolean("open", open).putString("last", last == null ? "" : last).apply();
      runOnUiThread(() -> FicharWidget.refresh(MainActivity.this));
    }
  }

  @Override
  protected void onCreate(Bundle saved) {
    super.onCreate(saved);
    getWindow().setStatusBarColor(0xFFFF4A1C);
    web = new WebView(this);
    WebSettings s = web.getSettings();
    s.setJavaScriptEnabled(true);
    s.setDomStorageEnabled(true);   // guarda los fichajes (localStorage)
    s.setAllowFileAccess(true);
    web.addJavascriptInterface(new Puente(), "Android");
    web.setWebViewClient(new WebViewClient());
    setContentView(web);
    if (saved != null) web.restoreState(saved);
    else web.loadUrl("file:///android_asset/index.html");
  }

  @Override
  protected void onResume() {
    super.onResume();
    if (web != null) web.evaluateJavascript("window.syncWidget&&syncWidget()", null);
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
EOF2

gradle -p "$P" assembleDebug --no-daemon
cp "$P/app/build/outputs/apk/debug/app-debug.apk" Fichar.apk
echo "APK lista: Fichar.apk"
