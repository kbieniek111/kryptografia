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


ZADANIE 22.
Wygeneruj parę kluczy EC z wykorzystaniem krzywej prime256v1. Zapisz klucz prywatny w pliku
priv22.pem, a publiczny w pub22.pem. Wyświetl parametry klucza publicznego.


ZADANIE 23.
Wygeneruj parę kluczy RSA o długości 4096 bitów. Zapisz klucz prywatny do priv23.pem, a klucz publiczny
do pub23.pem.
Zapisz słowo INFORMATYKA do pliku tekst23.txt. Zaszyfruj jego zawartość kluczem publicznym RSA,
wykorzystując padding OAEP. Zapisz szyfrogram do zad23.enc.


ZADANIE 24.
Odszyfruj plik zad23.enc za pomocą klucza prywatnego RSA priv23.pem. Zapisz odzyskany tekst do pliku
zad23.dec i wyświetl jego zawartość.


ZADANIE 25.
Wygeneruj parę kluczy RSA o długości 1024 bitów. Zapisz klucz prywatny do priv24.pem, a klucz publiczny
do pub24.pem.
Zapisz słowo UMCS do pliku tekst24.txt. Zaszyfruj jego zawartość kluczem publicznym RSA, wykorzystując
padding OAEP. Zapisz szyfrogram do zad24.enc.


ZADANIE 26.
Odszyfruj plik zad24.enc za pomocą klucza prywatnego RSA priv24.pem. Zapisz odzyskany tekst do pliku
zad24.dec i wyświetl jego zawartość.


ZADANIE 27.
Wygeneruj parę kluczy RSA o długości 4096 bitów. Zapisz klucz prywatny do pliku priv27.pem, a klucz
publiczny do pliku pub27.pem.
Zapisz słowo INFORMATYKA do pliku word27.txt.
Podpisz zawartość pliku word27.txt za pomocą klucza prywatnego RSA, wykorzystując algorytm SHA-256
oraz padding RSA-PSS. Ustaw długość soli na 32 bajty. Zapisz podpis do pliku signature27.bin.


ZADANIE 28.
Zweryfikuj podpis z pliku signature27.bin za pomocą klucza publicznego pub27.pem, używając tych samych
parametrów RSA-PSS jak w zadaniu 27.

ZADANIE 29.
Za pomocą hashcat złam hash MD5: 5f4dcc3b5aa765d61d8327deb882cf99
