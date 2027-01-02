# Sandacz Mała Wieś

Interaktywna aplikacja o Stowarzyszeniu Wędkarskim Sandacz Mała Wieś: gra w łowienie losowych ryb na pięciu łowiskach z poziomami gracza, codziennymi misjami i szafą strojów, aktualności, rodzaje zawodów, plan zawodów o Puchar Sandacza z kalkulatorem punktów, baza 24 ryb z quizem i dziennik połowów z rekordami.

Aplikacja to `index.html`, logo w pliku `logo.webp` i zdjęcia w folderze `zdjecia` oraz czcionki (licencja OFL) w folderze `czcionki`. Trzymaj je w jednym folderze. Otwórz `index.html` w przeglądarce albo opublikuj na dowolnym hostingu stron statycznych. Nie wymaga budowania ani serwera.

## Na telefonie

Po umieszczeniu na adresie https (na przykład w GitHub Pages) aplikację można dodać do ekranu głównego: w Androidzie z menu Chrome, na iPhonie przez Udostępnij i Do ekranu początkowego. Działa wtedy na pełnym ekranie i bez zasięgu. Potrzebne są wszystkie pliki z tego folderu.

## Pliki na Androida

Folder `android` zawiera małą aplikację, która wyświetla tę stronę z plików zapisanych w pakiecie. Bez internetu działa wszystko poza postami z Facebooka. Wymaga Androida 8 lub nowszego i jest dostosowana do Androida 16. `android/build.sh` tworzy plik AAB do Google Play oraz APK do instalacji bez sklepu. Zmienna `APP_ID=pl.sandacz.malawies` daje APK z identyfikatorem pierwszych wydań, który aktualizuje aplikację zainstalowaną z pliku i zachowuje jej dane. Skrypt wymaga kilku narzędzi, opisanych na początku skryptu. Przed kolejnym wydaniem zwiększ `versionCode` w `AndroidManifest.xml` i podpisz pliki tym samym kluczem, inaczej telefon lub sklep odrzuci aktualizację. Klucz nie jest częścią repozytorium.

## Dane

- Dziennik i rekordy gry zapisują się w `localStorage` przeglądarki.
- Streszczenia aktualności są w tablicy `NEWS`. Najnowsze posty wczytuje oficjalna wtyczka strony Facebooka, po zgodzie użytkownika.
- Przynęty i to, jakie ryby na nie biorą, są w obiekcie `B`, a wpływ pory dnia w obiekcie `PORY`.
- Stawy (zdjęcie, wymagany poziom, lista ryb, kolory wody `w`, glony `gl`) są w tablicy `STAWY`. Glony i rośliny rysuje funkcja `plant`. Każde 30 kg (`KGLV`) złowionych ryb daje poziom, najwyższy to 50 (`MAXLV`). Suma kilogramów jest w `localStorage` pod kluczem `sandacz.xp`.
- Listy ryb na stawach są w tablicy `RYBY`: po 14 wylosowanych gatunków, na odstojnikach jeszcze 6 dodatkowych, a po drugiej stronie stawu nr 2 (`sun`) wszystkie. Kolejność na liście wyboru podaje `PORD`; nowe łowiska dopisuj na końcu `STAWY`, bo numer jest zapisany u graczy.
- Stroje i sprzęt wędkarza, po jednym na każde 5 poziomów, są w tablicy `LOOK`, a 20 strojów z misji w tablicy `LOOK2`. Wybrany strój jest pod kluczem `sandacz.stroj`, liczba zdobytych z misji pod `sandacz.komplety`.
- Codzienne misje: rodzaje w obiekcie `MIS`, losowanie trzech w `draw3`, nagrody w kilogramach w `MKG`. Komplet trzech misji daje kolejny strój.
- Błękitna ryba (35,1–48 kg) trafia się w jednym z każdych 15 brań po drugiej stronie stawu nr 2. Jej wygląd, wagę i gatunki opisuje `SPEC`.
- Zanęty są w obiekcie `Z`. Każda działa na trzy rzuty (`FEED`) i dodaje swoje gatunki do losowania.
- Szerokość zielonego pola przy holu liczy funkcja `zone` z wagi ryby: od 56% paska do 20% przy 30 kg.
- Ekran startowy z logo to element `#start` na początku `index.html`.
- Złota ryba (20–30 kg) trafia się w jednym z każdych 20 brań, losuje ją funkcja `golden`. Po wyłowieniu okazuje się karpiem, szczupakiem, amurem albo linem (lista `GOLD`), o ile dany gatunek żyje w wybranym stawie.
- Scenę łowienia rysuje na płótnie funkcja `show`, przebieg gry liczy `step`. Dźwięki są syntezowane w przeglądarce, bez plików.
- Obrazki do aktualności i zawodów są w obiekcie `PIC`. Animacje wyłączają się przy systemowym ograniczeniu ruchu.
- Dane o zawodach są w obiekcie `Y`, a opisy, wymiary i wzory wagi ryb w obiekcie `F` w `index.html`.
- Treści pochodzą z publicznych źródeł podanych w stopce i wymagają zatwierdzenia przez stowarzyszenie.

## Ekran startowy

- `logo/start.mp4`: film z OpenArt (Seedance 2.0), sandacz wskakuje w logo, 3,75 s, z dźwiękiem. Ostatnia klatka to oryginalne logo. Gdy film nie może ruszyć albo system ogranicza ruch, widać samo `logo.webp`.

## Portrety ryb

- Folder `ryby`: akwarele wygenerowane w Canva AI, z wyciętym tłem. Każdy plik ma 800 na 435 px, pysk leży w punkcie (51, 237), a koniec ogona w x = 749, dlatego ryby pasują do siebie w bazie, dzienniku i grze. Złota i błękitna ryba to przebarwiony karp.
- W HTML wstawia je funkcja `draw`, a do gry wczytuje je `fimg`.

## Zdjęcia

- `polow.jpg`, `cukrownia.jpg`, `brzeg.jpg`, `staw.jpg`: VVerka5, Wikimedia Commons, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.pl), zmniejszone i przycięte. Linki do oryginałów są w zakładce O nas. Przy dalszym użyciu trzeba podać autora i zachować tę licencję.
- `odstojniki.jpg` i `srodkowy.jpg`: zdjęcia nadesłane przez twórcę aplikacji, przycięte i przeskalowane, drugie także rozjaśnione. Nie ma ich w repozytorium, trzeba je dodać do folderu `zdjecia` przed budowaniem.
- `z-lotu.jpg`: ortofotomapa, Geoportal, GUGiK, przycięta i rozjaśniona.
