# HUIDU TV | UUUIHA
Client Flutter WebView pentru https://extrawow.ro/ — nu include CMS-ul, parole sau invitații.

## GitHub / Codemagic
1. Creează un repository privat și încarcă fișierele din această arhivă la rădăcină (inclusiv lib și scripts).
2. În Codemagic conectează repository-ul, selectează configurarea YAML și pornește workflow-ul android-apk. APK-ul debug apare la Artifacts. Pentru distribuție stabilă folosește o cheie de semnare release proprie.
3. Workflow-ul ios-unsigned produce un .app nesemnat, NU un IPA instalabil. Pentru iPhone fizic trebuie configurate semnarea Apple, certificatul și provisioning profile, apoi flutter build ipa. App Store poate respinge aplicații care sunt doar WebView.

## Local
Instalează Flutter stable, Android SDK (și Xcode pe Mac). Rulează bash scripts/bootstrap.sh, apoi flutter run. Scriptul generează directoarele android și ios; nu îl rula peste personalizări native fără backup.

## Comportament
Catalogul și invitațiile sunt gestionate exclusiv pe extrawow.ro. Cookie-urile persistente ale CMS-ului sunt păstrate de WebView; nu există autentificare separată. Reîncărcarea paginii și revenirea din fundal (în afara fullscreen) verifică din nou accesul. Un stream extern deja pornit nu este oprit instantaneu la revocare. Navigarea principală este limitată la domeniul site-ului, iar /adm este blocat în navigarea aplicației; securitatea admin rămâne responsabilitatea serverului. Sursele media trebuie să fie compatibile HTTPS și autorizate. User-agent include HuiduTVApp/1.0; CMS-ul actual poate continua să clasifice dispozitivele ca mobil/tabletă, nu separat ca aplicație. Numele nativ de sub iconiță este fix până la un nou build. Bara nativă afișează HUIDU TV; numele din paginile CMS este dinamic.

## Validare
Proiect sursă, necompilat în mediul de livrare (Flutter/Xcode lipsesc). Testează build-ul, invitațiile, fullscreen, HLS și redarea pe Android/iOS înainte de distribuție. Nu publica parolele CMS în GitHub.

## Android Gradle fix
The APK workflow patches the resolved WebView dependency before building, replacing the obsolete ProGuard default with the optimized variant.
