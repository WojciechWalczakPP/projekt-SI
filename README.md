# System ekspercki: Co obejrzeć na Netflixie?

System ekspercki wspomagający wybór serialu na podstawie preferencji użytkownika, oparty na silniku wnioskowania CLIPS oraz interfejsie graficznym Tkinter (Python).

## Autorzy
- Wojciech Walczak (164145)
- Oskar Dudziak (164070)

## Środowisko i technologie
- Python 3.12
- clipspy 1.0.6
- PyInstaller 6.22.3
- Tkinter
- CLIPS

## Architektura projektu
- `facts.clp` – definicje szablonów faktów.
- `rules.clp` – reguły wnioskowania i generowania rekomendacji.
- `zasoby.json` – treści pytań, odpowiedzi, tytuły seriali i czasy oglądania.
- `engine.py` – komunikacja aplikacji z silnikiem CLIPS.
- `app.py` – interfejs graficzny użytkownika.
- `build.bat` – skrypt generujący wersję wykonywalną.
- `requirements.txt` – lista wymaganych bibliotek.

## Uruchomienie

### Z kodu źródłowego
```bash
pip install -r requirements.txt
python app.py
```
### Z pliku wykonywalnego
Rozpakuj cały folder app i uruchom plik app.exe.

### Generowanie pliku wykonywalnego
Aby utworzyć plik wykonywalny, uruchom build.bat (aplikacja zostanie utworzona w katalogu dist\app).