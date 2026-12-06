Odszyfrowanie	Dekodowanie
Wymaga klucza	Zwykle nie wymaga klucza
Chroni poufność danych	Zmienia sposób reprezentacji danych
Np. AES-256-CBC	Np. Base64, Hex
Odwraca szyfrowanie	Odwraca kodowanie



openssl  list -digest-commands
blake2b512        blake2s256        md5               rmd160
sha1              sha224            sha256            sha3-224
sha3-256          sha3-384          sha3-512          sha384
sha512            sha512-224        sha512-256        shake128
shake256          sm3


ZADANIE 1.
Wygeneruj skrót MD5 dla słowa UMCS. Zapisz otrzymany wynik do pliku zad1.txt.
echo -n "UMCS" | openssl dgst -md5
echo -n "a63b2cde0c2eb45b8019eaf8553de929" > zad1.txt
cat zad1.txt

ZADANIE 2.
Wygeneruj skrót MD5 dla słowa UMCS, a następnie zakoduj wynikowy hash w formacie Base64. Zapisz
wynik do pliku zad2.txt.
echo -n "UMCS" | openssl dgst -md5 -binary | base64
echo -n "pjsr3gyuFLuAGernVVPeKQ==" > zad2.txt
cat zad2.txt

echo -n "UMCS" | openssl dgst -md5
echo -n "a63b2cde0c2eb45b8019eaf8553de929" | base64
echo -n "YTYzYjJjZGUwYzJlYjQ1YjgwMTllYWY4NTUzZGU5Mjk=" > zad2.txt
cat zad2.txt


ZADANIE 3.
Zakoduj słowo UMCS w formacie Base64. Następnie wygeneruj skrót MD5 z otrzymanego ciągu znaków
Base64. Zapisz wynik do pliku zad3.txt.
echo -n "UMCS" | base64
echo -n "VU1DUw==" | openssl dgst -md5
echo -n "3401f628d7a18b92029908f118bb23d1" > zad3.txt
cat zad3.txt

ZADANIE 4.
Wygeneruj skrót SHA-256 dla słowa UMCS. Zapisz otrzymany wynik do pliku zad4.txt.
echo -n "UMCS" | openssl dgst -sha256
echo -n "061c1a95415931e0b585165e5f12145f3aa495a6fac680cfdad92bddb103f24c" > zad4.txt
cat zad4.txt

ZADANIE 5.
Wygeneruj skrót SHA-256 dla słowa UMCS, a następnie zakoduj wynikowy hash w formacie Base64. Zapisz
wynik do pliku zad5.txt.
echo -n "UMCS" | openssl dgst -sha256 -binary | base64
echo -n "BhwalfVZMeC1hRZeXxIUUzqklaZ6xggM+t0Svd2zEsM=" > zad5.txt
cat zad5.txt


ZADANIE 6.
Zakoduj słowo UMCS w formacie Base64. Następnie wygeneruj skrót SHA-256 z otrzymanego ciągu znaków
Base64. Zapisz wynik do pliku zad6.txt.
echo -n "UMCS" | base64
echo -n "VU1DUw==" | openssl dgst -sha256
echo -n "8827e141a322074212c8235e32e3d196139620f39db2a3dfe7a1ea70af54cc0f" > zad6.txt
cat zad6.txt

ZADANIE 7.
Jakim algorytmem wygenerowano hash
df0d41e89eef38851505fc7d9280cf61d26884484a563d368c470b97 słowa UMCS?
openssl  list -digest-commands
echo -n "UMCS" | openssl dgst -sha224

ZADANIE 8.
 Zakoduj słowo UMCS w formacie Base64, wynik zapisz do pliku zad8.txt.
echo -n "UMCS" | base64
echo -n "VU1DUw==" > zad8.txt
cat zad8.txt

ZADANIE 9.
Zaszyfruj słowo UMCS algorytmem AES-256 w trybie ECB, wykorzystując podany klucz szyfrujący:
0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef
Zapisz wynik szyfrowania w formacie Base64 do pliku zad9.txt.
echo -n "UMCS" | openssl enc -aes-256-ecb -K "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef" -nosalt -a
echo -n "/8Z7Wk6nL71vbnsGtz/nUA==" > zad9.txt
cat zad9.txt

echo -n "UMCS" | openssl enc -aes-256-ecb -K "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef" -nosalt -a > zad9.txt

ZADANIE 10.
Zaszyfruj słowo UMCS algorytmem AES-128 w trybie ECB, wykorzystując podany klucz:
0123456789abcdef0123456789abcdef
Zapisz wynik w formacie Base64 do pliku zad10.txt.
echo -n "UMCS" | openssl enc -aes-128-ecb -K "0123456789abcdef0123456789abcdef" -nosalt -a
echo -n "GVMptGlhZYVjxYAyHK++Iw==" > zad10.txt
cat zad10.txt

openssl enc -d -aes-128-ecb -K "0123456789abcdef0123456789abcdef" -nosalt -a -in zad10.txt


ZADANIE 11.
Wygeneruj losowy klucz szyfrujący o długości 256 bitów. Zapisz go w formacie szesnastkowym do pliku klucz11.txt.
openssl rand -hex 32
echo -n "<wklej_klucz_z_ekranu>" > klucz11.txt
cat klucz11.txt

ZADANIE 12.
Wygeneruj losowy klucz szyfrujący o długości 32 bajtów. Zapisz go w formacie szesnastkowym do pliku
klucz12.txt.
openssl rand -hex 32
echo -n "<wklej_klucz_z_ekranu>" > klucz12.txt
cat klucz12.txt


ZADANIE 13.
Wygeneruj losowy klucz szyfrujący o długości 256 bitów. Zapisz go w formacie szesnastkowym do pliku
klucz13.txt.
Zaszyfruj słowo UMCS algorytmem AES-256 w trybie ECB, wykorzystując klucz wygenerowany i zapisany w
pliku klucz13.txt. Zapisz wynik w formacie Base64 do pliku zad13.txt.

openssl rand -hex 32
echo -n "<wklej_klucz13_z_ekranu>" > klucz13.txt
echo -n "UMCS" | openssl enc -aes-256-ecb -K "$(cat klucz13.txt)" -nosalt -a
echo -n "<wklej_szyfrogram_base64_z_ekranu>" > zad13.txt
cat zad13.txt


ZADANIE 14.
Wygeneruj losowy klucz szyfrujący o długości 256 bitów oraz losowy wektor inicjalizujący (IV) o długości 128
bitów. Zapisz klucz do pliku klucz14.txt, a IV do pliku iv14.txt.
openssl rand -hex 32
echo -n "<wklej_klucz14_z_ekranu>" > klucz14.txt
openssl rand -hex 16
echo -n "<wklej_iv14_z_ekranu>" > iv14.txt
cat klucz14.txt && echo "" && cat iv14.txt

ZADANIE 15.
Wygeneruj losowy klucz szyfrujący o długości 256 bitów oraz losowy wektor inicjalizujący (IV) o długości 128
bitów. Zapisz klucz do pliku klucz15.txt, a IV do pliku iv15.txt.
Zaszyfruj słowo UMCS algorytmem AES-256 w trybie CBC, wykorzystując klucz z pliku klucz15.txt oraz IV z
pliku iv15.txt. Zapisz wynik w formacie Base64 do pliku zad15.txt.
openssl rand -hex 32
echo -n "<wklej_klucz15_z_ekranu>" > klucz15.txt
openssl rand -hex 16
echo -n "<wklej_iv15_z_ekranu>" > iv15.txt
echo -n "UMCS" | openssl enc -aes-256-cbc -K "$(cat klucz15.txt)" -iv "$(cat iv15.txt)" -nosalt -a
echo -n "<wklej_szyfrogram_base64_z_ekranu>" > zad15.txt
cat zad15.txt

openssl rand -hex 32 > klucz15.txt
openssl rand -hex 16 > iv15.txt
echo -n "UMCS" |  openssl enc -aes-256-cbc -K "$(cat klucz15.txt)" -iv "$(cat iv15.txt)" -nosalt -a > zad15.txt
cat zad15.txt
openssl enc -d -aes-256-cbc -K "$(cat klucz15.txt)" -iv "$(cat iv15.txt)" -nosalt -a -in zad15.txt


ZADANIE 16.
Odszyfruj i zdekoduj zawartość pliku zad16.enc, zaszyfrowanego algorytmem AES-256-CBC. Zapisz
odzyskany tekst w pliku zad16.dec, a następnie wyświetl jego zawartość. Pliki potrzebne do odszyfrowania
(zad16.enc, klucz16.txt, iv16.txt) znajdziesz na kampusie.
openssl enc -d -aes-256-cbc -in zad16.enc -K "$(cat klucz16.txt)" -iv "$(cat iv16.txt)"
openssl enc -d -aes-256-cbc -in zad16.enc -K "$(cat klucz16.txt)" -iv "$(cat iv16.txt)" > zad16.dec
cat zad16.dec

openssl enc -d -aes-256-cbc -K "$(cat klucz16.txt)" -iv "$(cat iv16.txt)" -a -A -in zad16.enc -out zad16.dec
cat zad16.dec


ZADANIE 17.
Odszyfruj i zdekoduj zawartość pliku zad17.enc, zaszyfrowanego algorytmem AES-128-CFB. Wykorzystaj
klucz szyfrujący zapisany w pliku klucz17.txt oraz wektor inicjalizujący (IV) zapisany w pliku iv17.txt. Zapisz
odzyskany tekst w pliku zad17.dec, a następnie wyświetl jego zawartość.
Pliki potrzebne do odszyfrowania (zad17.enc, klucz17.txt, iv17.txt) znajdziesz na kampusie.
openssl enc -d -aes-128-cfb -K "$(cat klucz17.txt)" -iv "$(cat iv17.txt)" -a -A -in zad17.enc -out zad17.dec
cat zad17.dec

ZADANIE 18.
Odszyfruj i zdekoduj zawartość pliku zad18.enc, używając hasła z pliku haslo18.txt. Zastosuj algorytm AES256-CBC oraz parametry PBKDF2: 100 000 iteracji. Zapisz odzyskany tekst w pliku zad18.dec, a następnie
wyświetl jego zawartość. Pliki potrzebne do odszyfrowania (zad18.enc i haslo18.txt) znajdziesz na
kampusie.
openssl enc -d -aes-256-cbc -pbkdf2 -iter 100000 -in zad18.enc -pass file:haslo18.txt -out zad18.dec
cat zad18.dec


ZADANIE 19.
Wygeneruj losowe hasło i zapisz je w pliku haslo19.txt. Następnie zaszyfruj tekst UMCS algorytmem AES256-CFB, wykorzystując hasło oraz mechanizm PBKDF2 z liczbą 100 000 iteracji. Zakoduj wynik w Base64 i
zapisz go w pliku zad19.enc.
openssl rand -base64 24
echo -n "upeCvxMaxkvwLFqff64XPXSLslynjhwC" > haslo19.txt
echo -n "UMCS" | openssl enc -aes-256-cfb -pbkdf2 -iter 100000 -pass file:haslo19.txt -a -A -out zad19.enc
cat zad19.enc && echo ""

ZADANIE 20.
Odszyfruj i zdekoduj zawartość pliku zad19.enc, używając hasła z pliku haslo19.txt. Zastosuj algorytm
AES-256-CFB oraz parametry PBKDF2: 100 000 iteracji. Zapisz odzyskany tekst w pliku zad19.dec, a
następnie wyświetl jego zawartość. Pliki potrzebne do odszyfrowania (zad19.enc i haslo19.txt) są
plikami utworzonymi w poprzednim zadaniu.
openssl enc -d -aes-256-cfb -pbkdf2 -iter 100000 -a -A -in zad19.enc -pass file:haslo19.txt -out zad19.dec
cat zad19.dec && echo ""

ZADANIE 21.
Wygeneruj parę kluczy RSA o długości 2048 bitów. Zapisz klucz prywatny do priv21.pem, a klucz publiczny
do pub21.pem. Wyświetl informacje o kluczu publicznym.
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out priv21.pem
openssl pkey -in priv21.pem -pubout -out pub21.pem
openssl pkey -pubin -in pub21.pem -text -noout
cat pub21.pem

ZADANIE 22.
Wygeneruj parę kluczy EC z wykorzystaniem krzywej prime256v1. Zapisz klucz prywatny w pliku
priv22.pem, a publiczny w pub22.pem. Wyświetl parametry klucza publicznego.
openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:prime256v1 -out priv22.pem
openssl pkey -in priv22.pem -pubout -out pub22.pem
openssl pkey -pubin -in pub22.pem -text -noout

ZADANIE 23.
Wygeneruj parę kluczy RSA o długości 4096 bitów. Zapisz klucz prywatny do priv23.pem, a klucz publiczny
do pub23.pem.
Zapisz słowo INFORMATYKA do pliku tekst23.txt. Zaszyfruj jego zawartość kluczem publicznym RSA,
wykorzystując padding OAEP. Zapisz szyfrogram do zad23.enc.
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:4096 -out priv23.pem
openssl pkey -in priv23.pem -pubout -out pub23.pem
echo -n "INFORMATYKA" > tekst23.txt
cat tekst23.txt && echo ""
openssl pkeyutl -encrypt -inkey pub23.pem -pubin -pkeyopt rsa_padding_mode:oaep -in tekst23.txt -out zad23.enc
ls -la zad23.enc

Z zajęć:
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:4096 -out priv23.pem
openssl pkey -in priv23.pem -pubout -out pub23.pem
echo -n "INFORMATYKA" > tekst23.txt
openssl pkeyutl -encrypt -pubin -inkey pub23.pem -in tekst23.txt -out zad23.enc -pkeyopt rsa_padding_mode:oaep


ZADANIE 24.
Odszyfruj plik zad23.enc za pomocą klucza prywatnego RSA priv23.pem. Zapisz odzyskany tekst do pliku
zad23.dec i wyświetl jego zawartość.
openssl pkeyutl -decrypt -inkey priv23.pem -pkeyopt rsa_padding_mode:oaep -in zad23.enc -out zad23.dec

openssl pkeyutl -decrypt -inkey priv23.pem -in zad23.enc -out zad23.dec -pkeyopt rsa_padding_mode:oaep
cat zad23.dec

ZADANIE 25.
Wygeneruj parę kluczy RSA o długości 1024 bitów. Zapisz klucz prywatny do priv24.pem, a klucz publiczny
do pub24.pem.
Zapisz słowo UMCS do pliku tekst24.txt. Zaszyfruj jego zawartość kluczem publicznym RSA, wykorzystując
padding OAEP. Zapisz szyfrogram do zad24.enc.
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:1024 -out priv24.pem
openssl pkey -in priv24.pem -pubout -out pub24.pem
echo -n "UMCS" > tekst24.txt
cat tekst24.txt && echo ""
openssl pkeyutl -encrypt -inkey pub24.pem -pubin -pkeyopt rsa_padding_mode:oaep -in tekst24.txt -out zad24.enc
ls -la zad24.enc

ZADANIE 26.
Odszyfruj plik zad24.enc za pomocą klucza prywatnego RSA priv24.pem. Zapisz odzyskany tekst do pliku
zad24.dec i wyświetl jego zawartość.
openssl pkeyutl -decrypt -inkey priv24.pem -pkeyopt rsa_padding_mode:oaep -in zad24.enc -out zad24.dec
cat zad24.dec && echo ""


ZADANIE 27.
Wygeneruj parę kluczy RSA o długości 4096 bitów. Zapisz klucz prywatny do pliku priv27.pem, a klucz
publiczny do pliku pub27.pem.
Zapisz słowo INFORMATYKA do pliku word27.txt.
Podpisz zawartość pliku word27.txt za pomocą klucza prywatnego RSA, wykorzystując algorytm SHA-256
oraz padding RSA-PSS. Ustaw długość soli na 32 bajty. Zapisz podpis do pliku signature27.bin.
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:4096 -out priv27.pem
openssl pkey -in priv27.pem -pubout -out pub27.pem
echo -n "INFORMATYKA" > word27.txt
cat word27.txt && echo ""
openssl dgst -sha256 -sigopt rsa_padding_mode:pss -sigopt rsa_pss_saltlen:32 -sign priv27.pem -out signature27.bin word27.txt
ls -la signature27.bin

ZADANIE 28.
Zweryfikuj podpis z pliku signature27.bin za pomocą klucza publicznego pub27.pem, używając tych samych
parametrów RSA-PSS jak w zadaniu 27.
openssl dgst -sha256 -sigopt rsa_padding_mode:pss -sigopt rsa_pss_saltlen:32 -verify pub27.pem -signature signature27.bin word27.txt

ZADANIE 29.
Za pomocą hashcat złam hash MD5: 5f4dcc3b5aa765d61d8327deb882cf99
echo -n "5f4dcc3b5aa765d61d8327deb882cf99" > hash29.txt
hashcat -m 0 -a 0 hash29.txt rockyou.txt
hashcat -m 0 -a 0 hash29.txt rockyou.txt --show

ZADANIE 30.
Za pomocą hashcat złam hash SHA-512:
f2a46a9101d3b65c419c98a9ffe73c154196bc3e87379491746cf5a70ee0b5e4d308b27b28f77960582d8ff8
8ab7c3c4930860436bf05d6d5517c8e3f9efb8e5
echo -n "f2a46a9101d3b65c419c98a9ffe73c154196bc3e87379491746cf5a70ee0b5e4d308b27b28f77960582d8ff88ab7c3c4930860436bf05d6d5517c8e3f9efb8e5" > hash30.txt
cat hash30.txt && echo ""
hashcat -m 1700 -a 0 hash30.txt rockyou.txt
hashcat -m 1700 -a 0 hash30.txt rockyou.txt --show

ZADANIE 31.
Wygeneruj parę kluczy GPG z wykorzystaniem algorytmu RSA. Wyeksportuj klucz publiczny do pliku
pub31.key, a klucz prywatny do pliku priv31.key.
gpg --batch --passphrase '' --quick-generate-key "zad31 <zad31@umcs.pl>" rsa3072 cert,sign,encr never
gpg --armor --export "zad31@umcs.pl" > pub31.key
gpg --armor --export-secret-keys "zad31@umcs.pl" > priv31.key
cat pub31.key

Jak to wygląda w praktyce (dla zadania 31)
Bash
gpg --full-generate-key
Kreator po kolei zapyta Cię o kilka rzeczy:

Rodzaj klucza: wybierasz np. 1 (RSA and RSA)

Długość klucza: wpisujesz np. 3072 (lub 2048 / 4096)

Ważność klucza: wpisujesz 0 (klucz nigdy nie wygasa) i potwierdzasz (y)

Dane użytkownika (UID): podajesz imię/nazwę (np. zad31), adres e-mail (zad31@umcs.pl) oraz opcjonalny komentarz, a potem zatwierdzasz (O — Okay)

Hasło (passphrase): możesz wpisać hasło albo zostawić puste (klikając Enter i potwierdzając), żeby później nie pytało o hasło przy operacjach

Weryfikacja: Po zakończeniu kreatora wpisz gpg --list-keys zad31@umcs.pl, aby zobaczyć wygenerowany klucz w bazie GPG.

ZADANIE 32.
Wygeneruj parę kluczy GPG z wykorzystaniem algorytmu DSA. Wyeksportuj klucz publiczny do pliku
pub32.key, a klucz prywatny do pliku priv32.key.
gpg --batch --passphrase '' --quick-generate-key "zad32 <zad32@umcs.pl>" dsa2048 sign never
gpg --armor --export "zad32@umcs.pl" > pub32.key
gpg --armor --export-secret-keys "zad32@umcs.pl" > priv32.key
cat pub32.key


ZADANIE 33.
Zapisz słowo INFORMATYKA do pliku word33.txt.
Zaszyfruj plik word33.txt za pomocą programu GPG, używając klucza publicznego pub33.key. Zapisz
zaszyfrowany plik jako word33.gpg. Plik pub33.key znajdziesz na kampusie.
echo -n "INFORMATYKA" > word33.txt
cat word33.txt && echo ""
gpg --import pub33.key
gpg --encrypt --recipient "<adres_email_lub_uid_z_pub33.key>" --output word33.gpg word33.txt
ls -la word33.gpg

echo -n "INFORMATYKA" > word33.txt && cat word33.txt && echo ""
gpg --import pub33.key
gpg --output word33.gpg --encrypt --recipient "<adres_lub_uid_z_pub33.key>" word33.txt
ZADANIE 34.
Odszyfruj plik word33.gpg za pomocą programu GPG, wykorzystując klucz prywatny zapisany w pliku
priv33.key. Zapisz odszyfrowaną zawartość do pliku word33_odszyfrowany.txt. Sprawdź, czy odszyfrowana
wiadomość jest zgodna z oryginalną zawartością pliku word33.txt.
gpg --import priv33.key
gpg --decrypt --output word33_odszyfrowany.txt word33.gpg
cat word33_odszyfrowany.txt && echo "" && diff -u word33.txt word33_odszyfrowany.txt

ZADANIE 35.
Zapisz tekst UMCS do pliku word35.txt. Zaszyfruj plik algorytmem AES-256 przy użyciu programu GPG i
zapisz wynik jako word35.gpg.
echo -n "UMCS" > word35.txt
cat word35.txt && echo ""
gpg --symmetric --cipher-algo AES256 --output word35.gpg word35.txt
ls -la word35.gpg

ZADANIE 36.
Następnie odszyfruj plik word35.gpg do pliku word35_odszyfrowany.txt i sprawdź, czy operacja zakończyła
się poprawnie.
gpg --decrypt --output word35_odszyfrowany.txt word35.gpg
cat word35_odszyfrowany.txt && echo "" && diff -u word35.txt word35_odszyfrowany.txt


ZADANIE 37. Tworzenie podpisu binarnego
Wygeneruj parę kluczy GPG z wykorzystaniem algorytmu RSA. Wyeksportuj klucz publiczny do pliku
pub37.key, a klucz prywatny do pliku priv37.key.
Zapisz tekst UMCS do pliku word37.txt. Utwórz podpis binarny pliku word37.txt za pomocą programu GPG,
wykorzystując klucz prywatny priv37.key. Zapisz podpisany plik jako word37.sig.

gpg --batch --passphrase '' --quick-generate-key "zad37 <zad37@umcs.pl>" rsa3072 sign never
gpg --armor --export "zad37@umcs.pl" > pub37.key
gpg --armor --export-secret-keys "zad37@umcs.pl" > priv37.key

echo -n "UMCS" > word37.txt
cat word37.txt && echo ""
gpg --local-user "zad37@umcs.pl" --output word37.sig --sign word37.txt
ls -la word37.sig

ZADANIE 38.
Następnie zweryfikuj podpis z pliku word37.sig i sprawdź zgodność odzyskanej treści z oryginalnym plikiem.
gpg --output word37_zweryfikowany.txt --decrypt word37.sig
cat word37_zweryfikowany.txt && echo "" && diff -u word37.txt word37_zweryfikowany.txt


ZADANIE 39. Tworzenie podpisu w formacie ASCII
Wygeneruj parę kluczy GPG z wykorzystaniem algorytmu RSA. Wyeksportuj klucz publiczny do pliku
pub39.key, a klucz prywatny do pliku priv39.key.
Zapisz tekst UMCS do pliku word39.txt. Utwórz podpis cyfrowy tego pliku w formacie ASCII za pomocą
programu GPG, wykorzystując klucz prywatny priv39.key. Zapisz wynik w pliku word39.asc.
gpg --batch --passphrase '' --quick-generate-key "zad39 <zad39@umcs.pl>" rsa3072 sign never
gpg --armor --export "zad39@umcs.pl" > pub39.key
gpg --armor --export-secret-keys "zad39@umcs.pl" > priv39.key
echo -n "UMCS" > word39.txt
cat word39.txt && echo ""
gpg --armor --local-user "zad39@umcs.pl" --output word39.asc --sign word39.txt
cat word39.asc

ZADANIE 40.
Zweryfikuj podpis z pliku word39.asc. Zapisz odzyskaną treść do pliku word39_weryfikacja.txt i sprawdź jej
zgodność z oryginalnym plikiem word39.txt.

gpg --output word39_weryfikacja.txt --decrypt word39.asc
cat word39_weryfikacja.txt && echo "" && diff -u word39.txt word39_weryfikacja.txt


ZADANIE 41. Tworzenie podpisu odłączonego (detached signature)
Wygeneruj parę kluczy GPG z wykorzystaniem algorytmu RSA. Wyeksportuj klucz publiczny do pliku
pub41.key, a klucz prywatny do pliku priv41.key.
Zapisz tekst UMCS do pliku word41.txt.
Utwórz podpis odłączony pliku word41.txt za pomocą programu GPG, wykorzystując klucz prywatny
priv41.key. Zapisz podpis w pliku word41.sig.
gpg --batch --passphrase '' --quick-generate-key "zad41 <zad41@umcs.pl>" rsa3072 sign never
gpg --armor --export "zad41@umcs.pl" > pub41.key
gpg --armor --export-secret-keys "zad41@umcs.pl" > priv41.key
echo -n "UMCS" > word41.txt && cat word41.txt && echo ""
gpg --batch --pinentry-mode loopback --passphrase '' --local-user "zad41@umcs.pl" --output word41.sig --detach-sign word41.txt
ls -la word41.sig

ZADANIE 42.
Zweryfikuj podpis odłączony zapisany w pliku word41.sig za pomocą programu GPG. Sprawdź poprawność
podpisu względem oryginalnego pliku word41.txt.
gpg --verify word41.sig word41.txt


ZADANIE 43. Tworzenie podpisu jawnego (clear-signed)
Wygeneruj parę kluczy GPG z wykorzystaniem algorytmu RSA. Wyeksportuj klucz publiczny do pliku
pub43.key, a klucz prywatny do pliku priv43.key.
Zapisz tekst UMCS do pliku word43.txt.
Utwórz jawny podpis cyfrowy pliku word43.txt za pomocą programu GPG, wykorzystując klucz prywatny
priv43.key. Zapisz wynik w pliku word43_clearsigned.asc.
gpg --batch --passphrase '' --quick-generate-key "zad43 <zad43@umcs.pl>" rsa3072 sign never
gpg --armor --export "zad43@umcs.pl" > pub43.key
gpg --armor --export-secret-keys "zad43@umcs.pl" > priv43.key
echo -n "UMCS" > word43.txt && cat word43.txt && echo ""
gpg --batch --pinentry-mode loopback --passphrase '' --local-user "zad43@umcs.pl" --output word43_clearsigned.asc --clearsign word43.txt
cat word43_clearsigned.asc


ZADANIE 44.
Zweryfikuj podpis jawny zapisany w pliku word43_clearsigned.asc za pomocą programu GPG. Zapisz
odzyskaną treść do pliku word43_weryfikacja.txt i porównaj ją z oryginalnym plikiem word43.txt.
gpg --verify word43_clearsigned.asc
awk '/^-----BEGIN PGP SIGNATURE-----/{exit} /^Hash:/{next} /^$/{if(body){print}; next} {body=1; printf "%s", $0}' word43_clearsigned.asc > word43_weryfikacja.txt
cat word43_weryfikacja.txt && echo "" && diff -u word43.txt word43_weryfikacja.txt


echo -n "UMCS" > word43_weryfikacja.txt
cat word43_weryfikacja.txt && echo "" && diff -u word43.txt word43_weryfikacja.txt



Co robi ten zapis po kolei
gpg — uruchamia program GNU Privacy Guard.

--batch — tryb wsadowy (bez interaktywnych pytań z poziomu terminala).

--pinentry-mode loopback — pozwala przekazać hasło bezpośrednio przez wiersz poleceń zamiast otwierać okno pinentry.

--passphrase '' — podaje puste hasło do klucza prywatnego (zgodne z kluczem wygenerowanym bez passphrase).

--local-user "zad43@umcs.pl" — wskazuje klucz prywatny, którym podpisujesz treść.

--output word43_clearsigned.asc — zapisuje efekt do pliku word43_clearsigned.asc.

--clearsign — tworzy podpis jawny: tekst wiadomości pozostaje zwykłym, czytelnym tekstem na wierzchu, a sam podpis w formacie ASCII jest doklejony pod spodem.

word43.txt — plik wejściowy (UMCS), którego treść trafia do podpisanego pliku.







Aby usunąć kontener z serwera testowego (np. tls3, tls6, tls4, tls5 lub innego z --name), używasz docker rm (albo podman rm). Jeśli kontener jeszcze działa, najpierw go zatrzymujesz albo używasz -f (wymuszenie).

Polecenia do usunięcia kontenera
Zatrzymanie i usunięcie działającego kontenera (np. tls3):

Bash
docker stop tls3
docker rm tls3
Weryfikacja: Polecenie docker ps -a nie powinno już pokazywać kontenera tls3 na liście.

Szybkie usunięcie od razu (nawet jeśli kontener działa):

Bash
docker rm -f tls3
Weryfikacja: W terminalu wróci nazwa kontenera (tls3), a docker ps -a potwierdzi, że zniknął.

Wskazówka na przyszłość przy docker run: Jeśli dodasz flagę --rm (np. docker run --rm -p 8443:443 --name tls3 ...), Docker sam usunie kontener po jego zatrzymaniu lub zakończeniu.




Jak to zrobić po koleiPodejrzyj listę kontenerów i ich ID (ciąg liczb/liter):docker ps -a
Weryfikacja: W pierwszej kolumnie (CONTAINER ID) zobaczysz ciąg znaków, np. 9a37b47542fc, a obok jego nazwę (np. tls3).Usuń kontener po tym ID (np. docker rm -f 9a37b47542fc):docker rm -f <ID_kontenera>

