from pathlib import Path
import plistlib,re
p=Path('android/app/src/main/AndroidManifest.xml');s=p.read_text();s=s.replace('<application','<uses-permission android:name="android.permission.INTERNET" />\n    <application',1);s=re.sub(r'android:label="[^"]+"','android:label="HUIDU TV | UUUIHA"',s,count=1);p.write_text(s)
p=Path('ios/Runner/Info.plist');d=plistlib.loads(p.read_bytes());d['CFBundleDisplayName']='HUIDU TV | UUUIHA';d['CFBundleName']='HUIDU TV';p.write_bytes(plistlib.dumps(d))
