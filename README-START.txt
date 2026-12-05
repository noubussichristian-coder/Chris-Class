CHRIS CLASS – MULTI-USER VERSION
================================

WAS JETZT NEU IST
- Registrierung mit Name, E-Mail und Passwort
- Anmeldung und Abmeldung
- Eigene Cloud-Daten pro Account (Noten, Aufgaben, Kalender, Vokabeln usw.)
- Daten werden auf mehreren Geräten nach dem Login synchronisiert
- Row Level Security: Nutzer dürfen nur ihre eigenen Datensätze lesen und ändern
- Der Gemini-/Claude-API-Schlüssel bleibt lokal im jeweiligen Browser und wird NICHT in die Cloud synchronisiert
- Die Website bleibt als PWA zum Home-Bildschirm hinzufügbar

WICHTIG: EIN GEMEINSAMER DIENST, PRIVATE ACCOUNTS
Alle Nutzer verwenden dieselbe Chris-Class-Webadresse. Sie müssen nicht jeweils eine eigene Website oder einen eigenen Server betreiben. Supabase speichert die Daten in einer gemeinsamen Datenbank, aber jeder Account hat einen strikt getrennten Datensatz. Die Datenbank-Regeln (RLS) erzwingen diese Trennung.

EINMALIGE EINRICHTUNG DURCH DEN BETREIBER
1. Bei https://supabase.com ein Projekt erstellen.
2. In Supabase unter Project Settings -> API die Project URL und den anon/public Key kopieren.
   NIEMALS den service_role-Key verwenden oder in die Website schreiben.
3. Die Datei config.js öffnen und diese Werte eintragen:
   supabaseUrl: "https://DEIN-PROJEKT.supabase.co"
   supabaseAnonKey: "DEIN_ANON_PUBLIC_KEY"
4. In Supabase -> SQL Editor die Datei supabase-setup.sql ausführen.
5. In Supabase -> Authentication -> Providers -> Email sicherstellen, dass Email aktiviert ist.
   Für den einfachsten Start kann Email confirmation deaktiviert werden. Wenn sie aktiviert bleibt,
   müssen neue Nutzer erst den Bestätigungslink in ihrer E-Mail anklicken.
6. In Supabase -> Authentication -> URL Configuration die URL deiner veröffentlichten Website
   als Site URL eintragen und die passende Redirect URL ergänzen.
7. Den gesamten Ordner (index.html, config.js, manifest.webmanifest, sw.js, icon.svg,
   supabase-setup.sql und diese Anleitung) auf einen HTTPS-Webhost laden, z. B. Netlify oder Vercel.
   config.js muss im selben Ordner wie index.html liegen.

NUTZUNG DURCH ANDERE
1. Sie öffnen dieselbe Webadresse.
2. Sie erstellen einen Account mit eigenem Namen, E-Mail und Passwort.
3. Danach sehen sie ihren eigenen leeren oder persönlichen Chris-Class-Bereich.
4. Sie können die Website über Teilen -> Zum Home-Bildschirm zu ihrem Handy-Home-Bildschirm hinzufügen.
5. Auf einem weiteren Gerät melden sie sich mit demselben Account an; ihre Cloud-Daten werden geladen.

BESTEHENDE DATEN
Beim allerersten Account auf dem bisherigen Browser versucht Chris Class, den alten lokalen Datenbestand
in diesen Account zu übernehmen. Spätere Accounts bekommen einen eigenen leeren Datenbereich.
Vor dem ersten Login bitte trotzdem eine Sicherungsdatei aus der alten Version exportieren.

GEMINI
Jeder Nutzer muss seinen eigenen Gemini-API-Schlüssel in den KI-Einstellungen eintragen, wenn jeder
selbst die KI verwenden soll. Der Schlüssel bleibt auf dem jeweiligen Gerät und wird nicht in der
Cloud-Datenbank gespeichert. Für eine große öffentliche Nutzung wäre ein geschützter Backend-Proxy
mit zentraler Abrechnung und Missbrauchsschutz die bessere Lösung.

SICHERHEITSHINWEISE
- Nur den Supabase anon/public Key in config.js eintragen. Der ist für Browser-Apps vorgesehen.
- Den service_role-Key niemals im Frontend hinterlegen.
- Die SQL-RLS-Regeln sind zwingend; nicht deaktivieren.
- HTTPS-Hosting verwenden.
- Ein Nutzerpasswort wird von Supabase Auth verwaltet, nicht von Chris Class selbst.
- Die App ist ein Schulplaner, kein Ersatz für ein geprüftes Datenschutz-/Sicherheitskonzept.
