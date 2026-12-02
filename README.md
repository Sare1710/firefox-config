# Firefox Config — taburi sub bara de adrese

O configurație minimalistă pentru Firefox, cu accent pe două schimbări vizuale:

- taburile sunt poziționate **sub bara de adrese**;
- taburile sunt dreptunghiulare, cu o rotunjire discretă de numai **4 px**, nu complet rotunde.

Configurația pornește de la tema open-source
[LittleFox](https://github.com/biglavis/LittleFox) și adaugă propriile ajustări
pentru ordinea barelor și forma taburilor.

![Firefox cu taburile sub bara de adrese](assets/screenshots/firefox-config.png)

![Detaliu al barei de adrese și al taburilor](assets/screenshots/tabs-detail.png)

## Caracteristici

- bara de adrese rămâne deasupra taburilor, în stil Safari;
- colțuri ale taburilor de `4px`, ușor rotunjite;
- lățime dinamică pentru tabul activ și cele inactive;
- buton de închidere afișat la trecerea cursorului peste tab;
- butoane dinamice în bara de navigare;
- bară de bookmark-uri dinamică și flotantă;
- bară de căutare în pagină flotantă;
- pagină „New Tab” curată, fără conținut sponsorizat.

Repository-ul **nu conține extensii**, parole, cookie-uri, istoric, bookmark-uri,
sesiuni, date Firefox Sync sau alte date personale.

## Structură

```text
.
├── chrome/
│   └── userChrome.css   # aspectul interfeței Firefox
├── user.js              # preferințe sigure pentru pagina New Tab
├── install.sh           # instalare cu backup automat
└── assets/screenshots/  # capturi realizate cu un profil Firefox curat
```

## Instalare

> CSS-ul `userChrome.css` modifică elemente interne Firefox și poate necesita
> actualizări după versiuni majore ale browserului.

### Varianta automată

1. Deschide `about:support` în Firefox.
2. La **Profile Folder / Director profil**, apasă **Open Folder**.
3. Închide complet Firefox.
4. Rulează scriptul și transmite calea profilului:

```bash
git clone https://github.com/Sare1710/firefox-config.git
cd firefox-config
./install.sh "/calea/către/profilul-Firefox"
```

Scriptul creează copii de siguranță pentru fișierele existente înainte să le
înlocuiască.

### Varianta manuală

1. Deschide `about:config`.
2. Setează `toolkit.legacyUserProfileCustomizations.stylesheets` la `true`.
3. Deschide directorul profilului din `about:support`.
4. Creează în profil un director numit `chrome`.
5. Copiază `chrome/userChrome.css` în directorul `chrome` al profilului.
6. Copiază `user.js` în rădăcina profilului.
7. Repornește Firefox.

## Personalizare

Rotunjirea taburilor se controlează la finalul fișierului
`chrome/userChrome.css`:

```css
:root {
  --tab-border-radius: 4px !important;
}
```

Folosește `0px` pentru colțuri complet pătrate sau o valoare mai mare pentru
mai multă rotunjire.

Principalele dimensiuni și întârzieri de animație se află în blocul `:root` de
la începutul aceluiași fișier.

## Compatibilitate

Configurația a fost verificată cu Firefox `160.0.1` pe Linux. Poate funcționa
și pe Windows sau macOS, însă poziția butoanelor ferestrei poate diferi.

## Credite

- [LittleFox](https://github.com/biglavis/LittleFox), creat de
  [biglavis](https://github.com/biglavis);
- LittleFox este inspirat din
  [Cascade](https://github.com/cascadefox/cascade);
- logica pentru bookmark-uri dinamice este adaptată din
  [FoxOne](https://github.com/Firnschnee/FoxOne).

## Licență

[MIT](LICENSE) — configurația poate fi folosită, modificată și redistribuită.
