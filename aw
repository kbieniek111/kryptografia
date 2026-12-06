BEZPIECZEŃSTWO SYSTEMÓW KOMPUTEROWYCH
Transport Layer Security (TLS) — Rozwiązania zadań
Opracowanie poleceń, wyników analizy oraz procedur dla zadań 6.1 – 6.7

Uwaga praktyczna: W oryginalnej instrukcji do ćwiczeń występują drobne błędy składniowe (brak spacji
przed flagami -connect i -showcerts , zbędne echo przed openssl lub brak flagi -servername
dla SNI). Wszystkie poniższe polecenia są poprawione i gotowe do uruchomienia w powłoce Bash (Linux /
WSL2).

Zadanie 6.1 — Analiza certyfikatu SSL/TLS witryny (github.com)
(a) Pobranie certyfikatu serwera https://github.com
Pobranie certyfikatu z wykorzystaniem rozszerzenia SNI ( -servername github.com ) i zapisanie go
w formacie PEM do pliku github.crt :
echo | openssl s_client -servername github.com -connect github.com:443 2>/dev/null
| openssl x509 -out github.crt
(b) Wyświetlenie certyfikatu w czytelnej postaci
openssl x509 -in github.crt -text -noout
(c) Analiza pól certyfikatu za pomocą narzędzia OpenSSL
Zestaw poleceń pozwalających odczytać poszczególne atrybuty bezpośrednio z pliku github.crt
oraz połączenia TLS:
openssl x509 -in github.crt -noout -subject
openssl x509 -in github.crt -noout -issuer
openssl x509 -in github.crt -noout -dates
openssl x509 -in github.crt -noout -ext subjectAltName
openssl x509 -in github.crt -noout -text | grep "Public Key Algorithm" -A 1
openssl x509 -in github.crt -noout -ext keyUsage,extendedKeyUsage

Pytanie z zadania
6.1(c)

Gdzie szukać i jak odczytać odpowiedź

Dla jakiej domeny
wystawiony jest
certyfikat?

Pole Subject: CN=github.com (główna nazwa domeny występuje po CN= ).

Kto wystawił certyfikat
(CA)?

Pole Issuer (pośredni urząd certyfikacji, np. Sectigo Public Server
Authentication CA DV E36 lub DigiCert TLS Hybrid ECC SHA384 2020
CA1 — zależnie od bieżącej rotacji certyfikatów GitHuba).

Kiedy wystawiony i
kiedy wygasa?

Pole Validity : daty Not Before (początek ważności) oraz Not After (data
wygaśnięcia).

Transport Layer Security (TLS) — Rozwiązania zadań 6.1–6.7 Page 1 of 6

Pytanie z zadania
6.1(c)

Gdzie szukać i jak odczytać odpowiedź

Jakie dodatkowe
domeny są
obsługiwane?

Rozszerzenie X509v3 Subject Alternative Name (SAN), np.
DNS:github.com, DNS:www.github.com .

Jaki algorytm i
długość klucza?

Sekcja Subject Public Key Info : np. id-ecPublicKey (klucz krzywej
eliptycznej ECDSA) o długości 256 bit (krzywa prime256v1 ).

Do czego może być
użyty certyfikat?

Rozszerzenia X509v3 Key Usage ( Digital Signature ) oraz Extended Key
Usage ( TLS Web Server Authentication , TLS Web Client
Authentication ).

Ile certyfikatów w
łańcuchu zaufania?

Sprawdzane poleceniem z zad. 6.2 ( -showcerts ): serwer wysyła zazwyczaj 2
certyfikaty (certyfikat liścia github.com oraz certyfikat pośredniego CA), a pełny
łańcuch do lokalnego magazynu zaufania ma 3 certyfikaty (wraz z Root CA).

Kto jest głównym CA
(Root CA)?

Widać w pierwszej linii wyjścia openssl s_client przy depth=2 (np.
USERTrust ECC Certification Authority lub DigiCert Global Root
CA ).

(d) Wyodrębnienie klucza publicznego do pliku
openssl x509 -in github.crt -pubkey -noout > github_pub.pem
Zadanie 6.2 — Pobranie całego łańcucha certyfikatów (github.com)
Poprawione polecenie pobierające cały łańcuch certyfikatów wysłanych przez serwer:
openssl s_client -servername github.com -connect github.com:443 -showcerts
</dev/null > gh.txt 2>/dev/null

Zliczenie liczby certyfikatów zapisanych w pliku gh.txt :
grep -c "BEGIN CERTIFICATE" gh.txt

Interpretacja łańcucha certyfikatów:
Liczba certyfikatów w pliku: wynik polecenia grep -c zwraca liczbę bloków BEGIN
CERTIFICATE (standardowo 2 certyfikaty przesyłane przez serwer; główny Root CA znajduje się
już w zaufanym magazynie systemu operacyjnego).
Certyfikat nr 1 (pierwszy od góry, indeks 0 s: ): należy bezpośrednio do serwera docelowego
( CN=github.com ) — jest to tzw. leaf certificate.
Certyfikat nr 2 (drugi blok, indeks 1 s: ): należy do pośredniego urzędu certyfikacji
(Intermediate CA), który podpisał certyfikat serwera GitHub.

Transport Layer Security (TLS) — Rozwiązania zadań 6.1–6.7 Page 2 of 6

Zadanie 6.3 — Analiza certyfikatu self-signed lokalnego serwera
(a) Uruchomienie kontenera z serwerem TLS
docker run -d -p 8443:443 --name tls3 docker.io/mazurkatarzyna/tls-ex3:latest

Wariant zapasowy (GitHub Container Registry):
docker run -d -p 8443:443 --name tls3 ghcr.io/mazurkatarzynaumcs/tls-ex3:latest
(b) Pobranie i wyświetlenie certyfikatu w czytelnej postaci
echo | openssl s_client -connect 127.0.0.1:8443 2>/dev/null | openssl x509 -out
ex63.crt
openssl x509 -in ex63.crt -text -noout
(c) Odpowiedzi na pytania analityczne dla certyfikatu self-signed
Pytanie z zadania
6.3(c)

Wartość odczytana z certyfikatu ex63.crt

Dla jakiej domeny
wystawiony?

Subject: C=PL, ST=Lubelskie, L=Lublin, O=UMCS, OU=MFI,
CN=localhost (domena: localhost ).

Kto wystawił
certyfikat (CA)?

Issuer: C=PL, ST=Lubelskie, L=Lublin, O=UMCS, OU=MFI,
CN=localhost (pola Issuer i Subject są identyczne — certyfikat podpisany
własnym kluczem).

Kiedy wystawiony i
kiedy wygasa?

Not Before: Dec 4 17:29:18 2025 GMT , Not After: Dec 4 17:29:18
2026 GMT (ważny dokładnie 1 rok).

Dodatkowe domeny
(SAN)?

Brak rozszerzenia Subject Alternative Name (certyfikat nie definiuje
dodatkowych domen alternatywnych).

Algorytm i długość
klucza?

rsaEncryption (RSA) o długości 2048 bitów (algorytm podpisu:
sha256WithRSAEncryption ).

Do czego może być
użyty certyfikat?

W rozszerzeniu X509v3 Basic Constraints: critical widnieje CA:TRUE , co
oznacza, że certyfikat może pełnić rolę urzędu certyfikacji (podpisywać certyfikaty) oraz
służyć do uwierzytelniania lokalnego serwera.

Ile certyfikatów w
łańcuchu zaufania?

1 certyfikat — certyfikat typu self-signed stanowi jednoelementowy łańcuch sam dla
siebie.

Kto jest głównym
CA (Root CA)?

Ten sam podmiot co właściciel certyfikatu: CN=localhost ( O=UMCS, OU=MFI ).

(d) Wyodrębnienie klucza publicznego do pliku
openssl x509 -in ex63.crt -pubkey -noout > ex63_pub.pem

Transport Layer Security (TLS) — Rozwiązania zadań 6.1–6.7 Page 3 of 6

Zadanie 6.4 — Łańcuch certyfikatów serwera https://127.0.0.1:8443
Pobranie pełnego łańcucha i sprawdzenie liczby certyfikatów:
openssl s_client -connect 127.0.0.1:8443 -showcerts </dev/null > local_chain.txt
2>/dev/null
grep -c "BEGIN CERTIFICATE" local_chain.txt

Wniosek: W pliku znajduje się dokładnie 1 certyfikat ( 0 s:C=PL, ..., CN=localhost ). Ponieważ
jest to certyfikat self-signed, ten pojedynczy certyfikat należy jednocześnie do samego serwera oraz
pełni rolę własnego wystawcy (CA), a OpenSSL zgłasza błąd weryfikacji ( verify
error:num=18:self-signed certificate ).
Zadanie 6.5 — Weryfikacja wiedzy przez serwer testowy (port 8447)
(a) Uruchomienie kontenera testowego
docker run -d -p 8447:443 --name tls6 docker.io/mazurkatarzyna/tls-ex6:latest
(b) Pobranie losowego certyfikatu z endpointa /cert
curl -s http://127.0.0.1:8447/cert > cert.pem
cat cert.pem
(c) Wyodrębnienie klucza publicznego i wysłanie na /public
openssl x509 -in cert.pem -pubkey -noout > public_key.pem
curl -X POST http://127.0.0.1:8447/public -F "public_key=@public_key.pem"
(d) Odczytanie parametrów z wylosowanego certyfikatu cert.pem
Ponieważ serwer generuje losowy certyfikat dla każdej sesji, odczytaj wartości bezpośrednio z
własnego pliku cert.pem :
openssl x509 -in cert.pem -text -noout

issued_date — wartość po Not Before: (dokładnie w formacie z certyfikatu, np. Nov 23
09:59:40 2026 GMT ).
expiry_date — wartość po Not After : (np. Jun 2 09:59:40 2027 GMT ).
issuer — pole Issuer: (np. CN=IdenTrust Authority, O=IdenTrust, C=PL lub samo CN
zgodne ze schematem w /apidocs ).
key_algorithm — algorytm z Public Key Algorithm: (np. RSA lub rsaEncryption / EC —
sprawdź przykład w http://127.0.0.1:8447/apidocs ).
key_size — liczba bitów klucza jako liczba całkowita, np. 2048 lub 4096 .
primary_domain — domena z pola Subject: CN=... (np. secure456.edu ).
Transport Layer Security (TLS) — Rozwiązania zadań 6.1–6.7 Page 4 of 6

san_domains — lista domen z sekcji X509v3 Subject Alternative Name (np.
["www.secure456.edu", "api.secure456.edu"] ).
key_usage — tablica zastosowań z X509v3 Key Usage (np. ["Digital Signature", "Key
Encipherment"] ).
(e) Wysłanie odpowiedzi JSON na endpoint /validate
curl -X POST "http://127.0.0.1:8447/validate" \
-H "accept: application/json" \
-H "Content-Type: application/json" \
-d '{
"primary_domain": "secure456.edu",
"issuer": "IdenTrust Authority",
"san_domains": ["www.secure456.edu"],
"issued_date": "Nov 23 09:59:40 2026 GMT",
"expiry_date": "Jun 2 09:59:40 2027 GMT",
"key_algorithm": "RSA",
"key_size": 4096,
"key_usage": ["Digital Signature", "Key Encipherment"]
}'
Wskazówka: Przed wysłaniem otwórz w przeglądarce http://127.0.0.1:8447/apidocs (Swagger
UI), aby upewnić się co do dokładnego formatu pól JSON oczekiwanego przez tę wersję kontenera.
Zadanie 6.6 — Deszyfrowanie ruchu TLS za pomocą klucza prywatnego RSA
(a)–(b) Uruchomienie serwera z klasyczną wymianą kluczy TLS_RSA
Uwaga: W instrukcji pojawia się port 8445:443 w pierwszym poleceniu oraz 8447:443 w
zapasowym — dopasuj port w Wiresharku do tego, który faktycznie zmapowałeś przy uruchomieniu
kontenera:

docker run -d -p 8445:443 --name tls4 docker.io/mazurkatarzyna/tls-ex4:latest
(c)–(e) Analiza pliku nettraffic1.pcapng w Wiresharku
(c) Przed dodaniem klucza: Pakiety warstwy aplikacji są widoczne jako zaszyfrowane rekordy
TLSv1.2 Application Data — nie da się odczytać przesyłanych żądań ani odpowiedzi HTTP.
(d) Konfiguracja w Wiresharku: Wejdź w Edit > Preferences > Protocols > TLS , kliknij
Edit... obok RSA keys list i dodaj wpis:
IP address: 0.0.0.0
Port: 8443 (dla gotowego zrzutu nettraffic1.pcapng )
Protocol: http
Key File: ścieżka do pliku server.key
(e) Po zatwierdzeniu (OK): Wireshark odszyfrowuje pre-master secret, wylicza klucze sesyjne i
wyświetla odszyfrowany ruch jako protokół HTTP (zakładka Decrypted TLS na dole okna pakietu).

Transport Layer Security (TLS) — Rozwiązania zadań 6.1–6.7 Page 5 of 6

(f) Przechwycenie i odszyfrowanie ruchu z lokalnego kontenera
1. Wyciągnij klucz prywatny serwera z działającego kontenera tls4 (np. docker cp
tls4:/etc/ssl/private/server.key ./server_tls4.key lub analogicznej ścieżki wskazanej w
konfiguracji Apache/Nginx kontenera).
2. Włącz przechwytywanie w Wiresharku na interfejsie pętli zwrotnej ( Loopback: lo / Adapter for
loopback traffic capture ).
3. Wyślij żądanie do serwera (wymuszając szyfr TLS_RSA , jeśli klient domyślnie negocjuje ECDHE):
curl -k --ciphers AES256-SHA https://127.0.0.1:8445
4. Dodaj w RSA keys list wpis dla portu 8445 , protokołu http i pliku server_tls4.key , aby
odczytać odszyfrowaną odpowiedź HTTP.
Zadanie 6.7 — Deszyfrowanie ruchu TLS (ECDHE / PFS) przez
SSLKEYLOGFILE
(a)–(b) Uruchomienie nowoczesnego serwera TLS (ECDHE / Forward Secrecy)
docker run -d -p 8446:443 --name tls5 docker.io/mazurkatarzyna/tls-ex5:latest
(c)–(g) Przechwycenie kluczy sesyjnych z przeglądarki lub cURL
W oknie terminala ustaw zmienną środowiskową SSLKEYLOGFILE i uruchom z tego samego okna
przeglądarkę (lub curl ):
export SSLKEYLOGFILE=/tmp/sslkeys.log
firefox &
Alternatywnie w WSL2 bez trybu graficznego przeglądarki: po ustawieniu export
SSLKEYLOGFILE=/tmp/sslkeys.log ruch wygenerowany poleceniem curl -k
https://127.0.0.1:8446 również zapisze sekrety sesyjne TLS 1.2/1.3 do pliku /tmp/sslkeys.log .
Weryfikacja utworzenia pliku z kluczami sesyjnymi:
file /tmp/sslkeys.log
cat /tmp/sslkeys.log
(h) Podpięcie pliku kluczy w Wiresharku
1. Zatrzymaj przechwytywanie pakietów na interfejsie loopback po odwiedzeniu
https://127.0.0.1:8446 .
2. Przejdź do Edit > Preferences > Protocols > TLS (w polskiej wersji: Edytuj > Preferencje
> Protokoły > TLS ).
3. W polu (Pre)-Master-Secret log filename wskaż plik /tmp/sslkeys.log i zatwierdź przyciskiem
OK.
4. Pakiety TLS (mimo użycia wymiany kluczy ECDHE i Forward Secrecy) zostaną natychmiast
odszyfrowane do czytelnego ruchu HTTP.
