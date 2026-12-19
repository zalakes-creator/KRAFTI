#!/usr/bin/env bash
# Run from the folder that contains pubspec.yaml and lib/ (this folder).
set -e
flutter create --org com.krafti --project-name krafti --platforms android .
python3 - <<'PY'
import re
p='android/app/src/main/AndroidManifest.xml'
s=open(p).read()
perm='<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>\n    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>\n    '
meta='<meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" android:value="ca-app-pub-9264955306779498~5408025608"/>'
if 'APPLICATION_ID' not in s:
    s=s.replace('<application','<uses-permission android:name="android.permission.INTERNET"/>\n    <application',1) if 'permission.INTERNET' not in s else s
    s=re.sub(r'(<application[^>]*>)',r'\1\n        '+meta,s,1)
    s=s.replace('<application',perm+'<application',1)
    s=s.replace('<queries>','<queries>\n        <intent><action android:name="android.intent.action.DIAL"/></intent>\n        <intent><action android:name="android.intent.action.VIEW"/><data android:scheme="https"/></intent>',1) if '<queries>' in s else s.replace('</manifest>','    <queries>\n        <intent><action android:name="android.intent.action.DIAL"/></intent>\n        <intent><action android:name="android.intent.action.VIEW"/><data android:scheme="https"/></intent>\n    </queries>\n</manifest>')
    s=s.replace('<application','<application',1)
    open(p,'w').write(s)
print('manifest patched')
PY
flutter pub get
flutter analyze || true
echo "Done. Run: flutter run   (debug = Google TEST ads)   |   flutter build appbundle --release   (live ads)"
