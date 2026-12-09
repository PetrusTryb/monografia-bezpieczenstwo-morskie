# Bezpieczeństwo mórz i oceanów z wykorzystaniem technologii kosmicznych i satelitarnych

Zunifikowana akademicka wersja monografii studenckiej przygotowanej w ramach zajęć specjalności **Technologie geoinformatyczne i mobilne** (Gdańsk, 2026), przeniesiona do systemu składu **Typst**.

## Struktura repozytorium

```text
.
├── main.typ                       # Dokument główny, strona tytułowa, spis treści, bibliografia
├── template.typ                   # Minimalistyczny szablon akademicki (STIX Two, tabele, podsumowania)
├── references.yml                 # Ujednolicona bibliografia (Hayagriva YAML, styl IEEE)
├── chapters/
│   ├── 01-atlantyk.typ            # Rozdział 1 – Ocean Atlantycki
│   ├── 02-szlaki-morskie.typ      # Rozdział 2 – Szlaki transportu morskiego
│   ├── 03-ciesnina-tajwanska.typ  # Rozdział 3 – Cieśnina Tajwańska i morza chińskie
│   ├── 04-morze-baltyckie.typ     # Rozdział 4 – Morze Bałtyckie
│   └── 05-akronimy.typ            # Wspólny wykaz skrótów i akronimów
├── assets/images/                 # Ryciny, mapy i schematy wykorzystane w rozdziałach
└── .github/workflows/build.yml    # Automatyczne budowanie PDF w GitHub Actions
```

## Lokalne budowanie PDF

Wymagany jest [Typst](https://typst.app/) (`>= 0.13`) oraz zainstalowane czcionki `STIX Two Text` / `STIX Two Math` (w Fedorze/Ubuntu pakiet `stix-fonts` / `fonts-stix`).

- **Wersja robocza** (z widocznymi ramkami `#todo[...]` wskazującymi miejsca wymagające dopracowania):
  ```bash
  typst compile main.typ monografia-draft.pdf
  ```
- **Wersja końcowa / czysta** (ukrywa uwagi robocze i etykietę *WERSJA ROBOCZA*):
  ```bash
  typst compile main.typ monografia.pdf --input draft=false
  ```

## Automatyzacja (GitHub Actions)

Każdy `push` oraz `pull_request` do gałęzi `main` automatycznie kompiluje obie wersje PDF (`monografia.pdf` i `monografia-draft.pdf`) i udostępnia je jako artefakty w zakładce **Actions**. Wypchnięcie taga postaci `v*` publikuje gotowe pliki PDF jako GitHub Release.
