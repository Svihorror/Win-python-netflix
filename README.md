# Win-python-netflix

**[English](#english)** | **[Polski](#polski)**

---

## English

A lightweight desktop launcher for **Windows (64-bit)** that opens **Netflix (`netflix.com/pl`)** in a dedicated, minimalist app window without the browser's top address bar or tabs — bundled with a self-contained **Python 3.13 Portable** environment (no system-wide Python installation required).

### What does this program do?

The `netflix.py` script (launched silently via `Start_Netflix.bat`) opens Google Chrome in application mode (`--app`) using **Selenium**:

- **Borderless-style app window (no top browser bar)** — launches `https://www.netflix.com/pl/` as a standalone application window without the URL bar, tabs, or browser clutter.
- **Fixed size & centered on screen** — automatically detects your Windows display resolution and centers the window at **1120 × 740 px**.
- **Hidden scrollbars** — injects custom CSS via Chrome DevTools Protocol (CDP) to completely hide scrollbars across pages.
- **Persistent login & session data** — stores browser profile data locally in `Python/Scripts/Netflix/Data/`, keeping your Netflix account logged in between runs.
- **Runs silently without a console window** — uses `pythonw.exe` and `CREATE_NO_WINDOW` so no black terminal window stays open; if an error occurs, it displays a clean native Windows message box.
- **Self-contained Python 3.13 Portable** — includes a ready-to-use portable Python 3.13 runtime with `selenium` pre-installed (and `Start_Netflix.bat` automatically installs `selenium` if ever missing).

### Project Structure

```text
Win-python-netflix/
├── Python/
│   ├── Python-Portable/              # Portable Python 3.13 environment (Windows x64)
│   │   ├── python.exe / pythonw.exe  # Python interpreters (console & windowless)
│   │   ├── Start_Python_Konsola.bat  # Opens CMD with Portable Python configured
│   │   ├── Start_REPL.bat            # Starts interactive Python shell (REPL)
│   │   ├── Scripts/                  # pip executables (pip.exe)
│   │   └── Lib/site-packages/        # Installed packages (including Selenium)
│   └── Scripts/
│       └── Netflix/
│           ├── Start_Netflix.bat     # Main launcher for the Netflix app
│           ├── netflix.py            # Script configuring and opening the Netflix window
│           └── Data/                 # Local Chrome user profile (created automatically)
└── README.md
```

### Requirements

- **Windows 10 / 11 (64-bit)**
- **Google Chrome** installed
- *(No Python installation needed — Portable Python 3.13 is included in `Python/Python-Portable`)*

### How to run

1. Download or clone this repository.
2. Open the folder:
   ```text
   Python\Scripts\Netflix\
   ```
3. Double-click **`Start_Netflix.bat`**.
   *(You can also create a desktop shortcut to `Start_Netflix.bat` or pin it to the Start menu).*

> **Tip:** Make sure any previous Netflix app window is closed before launching a new one (they share the local profile in `Data/`).

---

## Polski

Lekka aplikacja desktopowa dla systemu **Windows (64-bit)** uruchamiająca serwis **Netflix (`netflix.com/pl`)** w dedykowanym, minimalistycznym oknie bez paska adresu i kart przeglądarki — wraz z wbudowanym środowiskiem **Python 3.13 Portable** (niewymagającym instalacji Pythona w systemie).

### Co robi ten program?

Skrypt `netflix.py` (uruchamiany w tle przez `Start_Netflix.bat`) otwiera Google Chrome w trybie aplikacji (`--app`) z użyciem biblioteki **Selenium**:

- **Okno bez górnego paska przeglądarki** — uruchamia `https://www.netflix.com/pl/` jako osobne okno aplikacji (bez paska adresu, zakładek i zbędnych elementów interfejsu).
- **Stały rozmiar i wyśrodkowanie na ekranie** — automatycznie pobiera rozdzielczość monitora w systemie Windows i ustawia wyśrodkowane okno o wymiarach **1120 × 740 px**.
- **Ukryte paski przewijania (scrollbary)** — wstrzykuje style CSS przez Chrome DevTools Protocol (CDP), całkowicie ukrywając paski przewijania na stronie.
- **Zapisywanie sesji i logowania** — tworzy lokalny katalog `Python/Scripts/Netflix/Data/`, dzięki czemu po jednorazowym zalogowaniu konto Netflix i ustawienia są pamiętane przy kolejnych uruchomieniach.
- **Działanie bez okna konsoli** — uruchamia skrypt przez `pythonw.exe` oraz ukrywa proces sterownika przeglądarki (`CREATE_NO_WINDOW`), a w razie problemu wyświetla czytelne okienko komunikatu systemowego Windows.
- **Samowystarczalny Python 3.13 Portable** — w repozytorium znajduje się gotowe środowisko Python 3.13 z zainstalowanym pakietem `selenium` (a w razie jego braku skrypt `.bat` potrafi go automatycznie doinstalować).

### Struktura projektu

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

### Wymagania

- System **Windows 10 / 11 (64-bit)**
- Zainstalowana przeglądarka **Google Chrome**
- *(Nie trzeba instalować Pythona w systemie — jest już dołączony w folderze `Python/Python-Portable`)*

### Jak uruchomić?

1. Pobierz repozytorium (lub sklonuj je na dysk).
2. Wejdź do folderu:
   ```text
   Python\Scripts\Netflix\
   ```
3. Kliknij dwukrotnie plik **`Start_Netflix.bat`**.
   *(Możesz też utworzyć skrót do pliku `Start_Netflix.bat` na Pulpicie lub przypiąć go do menu Start).*

> **Wskazówka:** Przed ponownym uruchomieniem aplikacji upewnij się, że poprzednie okno Netflixa zostało zamknięte (korzystają ze wspólnego profilu w katalogu `Data/`).
