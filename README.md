# Win-python-netflix

Lekka aplikacja desktopowa dla systemu **Windows (64-bit)** uruchamiająca serwis **Netflix (`netflix.com/pl`)** w dedykowanym, minimalistycznym oknie bez paska adresu i kart przeglądarki — wraz z wbudowanym środowiskiem **Python 3.13 Portable** (niewymagającym instalacji Pythona w systemie).

---

## Co robi ten program?

Skrypt `netflix.py` (uruchamiany w tle przez `Start_Netflix.bat`) otwiera Google Chrome w trybie aplikacji (`--app`) z użyciem biblioteki **Selenium**:

- **Okno bez górnego paska przeglądarki** — uruchamia `https://www.netflix.com/pl/` jako osobne okno aplikacji (bez paska adresu, zakładek i zbędnych elementów interfejsu).
- **Stały rozmiar i wyśrodkowanie na ekranie** — automatycznie pobiera rozdzielczość monitora w systemie Windows i ustawia wyśrodkowane okno o wymiarach **1120 × 740 px**.
- **Ukryte paski przewijania (scrollbary)** — wstrzykuje style CSS przez Chrome DevTools Protocol (CDP), całkowicie ukrywając paski przewijania na stronie.
- **Zapisywanie sesji i logowania** — tworzy lokalny katalog `Python/Scripts/Netflix/Data/`, dzięki czemu po jednorazowym zalogowaniu konto Netflix i ustawienia są pamiętane przy kolejnych uruchomieniach.
- **Działanie bez okna konsoli** — uruchamia skrypt przez `pythonw.exe` oraz ukrywa proces sterownika przeglądarki (`CREATE_NO_WINDOW`), a w razie problemu wyświetla czytelne okienko komunikatu systemowego Windows.
- **Samowystarczalny Python 3.13 Portable** — w repozytorium znajduje się gotowe środowisko Python 3.13 z zainstalowanym pakietem `selenium` (a w razie jego braku skrypt `.bat` potrafi go automatycznie doinstalować).

---

## Struktura projektu

```text
Win-python-netflix/
├── Python/
│   ├── Python-Portable/              # Przenośne środowisko Python 3.13 (Windows x64)
│   │   ├── python.exe / pythonw.exe  # Interpretery Pythona (konsolowy i okienkowy)
│   │   ├── Start_Python_Konsola.bat  # Uruchamia konsolę CMD z gotowym Pythonem Portable
│   │   ├── Start_REPL.bat            # Uruchamia interaktywny tryb Pythona (REPL)
│   │   ├── Scripts/                  # Narzędzia pip (pip.exe)
│   │   └── Lib/site-packages/        # Zainstalowane biblioteki (m.in. Selenium)
│   └── Scripts/
│       └── Netflix/
│           ├── Start_Netflix.bat     # Główny plik uruchomieniowy aplikacji Netflix
│           ├── netflix.py            # Skrypt konfigurujący i otwierający okno Netflix
│           └── Data/                 # Lokalny profil przeglądarki (tworzony automatycznie)
└── README.md
```

---

## Wymagania

- System **Windows 10 / 11 (64-bit)**
- Zainstalowana przeglądarka **Google Chrome**
- *(Nie trzeba instalować Pythona w systemie — jest już dołączony w folderze `Python/Python-Portable`)*

---

## Jak uruchomić?

1. Pobierz repozytorium (lub sklonuj je na dysk).
2. Wejdź do folderu:
   ```text
   Python\Scripts\Netflix\
   ```
3. Kliknij dwukrotnie plik **`Start_Netflix.bat`**.
   *(Możesz też utworzyć skrót do pliku `Start_Netflix.bat` na Pulpicie lub przypiąć go do menu Start).*

> **Wskazówka:** Przed ponownym uruchomieniem aplikacji upewnij się, że poprzednie okno Netflixa zostało zamknięte (korzystają ze wspólnego profilu w katalogu `Data`).
