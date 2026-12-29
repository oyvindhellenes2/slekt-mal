# Slektsprosjekt (mal)

Slektsforsking med eit tre som kan etterprøvast. Kvar kopling har ei kjelde og ein tryggleiksgrad. Treet blir bygd til ei lokal nettside, ein A0-plakat (PDF) og ei passordverna familieside.

Malen er laga ut frå eit fungerande prosjekt. **Start med `OPPSETT.md`.**

## Mappeoppsett
To repo ved sida av kvarandre:
```
~/slekt/
  verktøy/        ← repoet slekt-verktoy-open (Go: kontroll, bygg, nettside, webapp)
  <slekta-di>/    ← ein kopi av dette repoet, med dine data
```

## Bruk
```sh
make kontroll   # finn feil i data/tree.json
make bygg       # kontroll + eksport/index.html
make opne       # byggjer og opnar sida (macOS: open)
make pdf        # byggjer og lagar eksport/slektstre-A0.pdf (krev Chrome/Chromium)
make nett       # data og passord-hash til webappen i eksport/nett/
```

## Filer
| Fil/mappe | Kva |
|---|---|
| `OPPSETT.md` | Første gongs oppsett. Blir sletta når det er gjort. |
| `CLAUDE.md` / `AGENTS.md` | Reglar for KI-agenten (same innhald, for Claude Code og andre agentar) |
| `METODE.md` | Forskingsreglane. Les dei først. |
| `KJELDER.md` | Kvar vi finn kva, og tilgang |
| `STATUS.md` | Kvar vi står og neste steg |
| `TODO.md` / `MANUELLE-STEG.md` | Det KI-en kan gjere / det eigaren må gjere |
| `PUBLISERING.md` | Avgjerder om familiesida på nett |
| `data/tree.json` | Einaste fasit: personar, koplingar, kjelder |
| `data/research-status.json` | Opne spørsmål |
| `data/stader.json` | Stadregister for kartet |
| `data/funn.json` | Funn til Funn-sida |
| `data/nett.json` | Kva greiner som er med på nettsida |
| `greiner/<grein>/` | Kjeldenotat (`kjelder/kNNN-namn.md`), avkrefta spor, biografiar og bilete |
| `intervju/` | Spørsmål til familien og svar |
| `logg/` | Éin fil per økt |
| `originalar/` | Nedlasta og skanna kjelder |
| `privat/` | Det som ikkje skal delast, **utanfor git**. Her ligg passordet til nettsida. |
| `eksport/` | Bygd nettside og PDF. Blir aldri redigert for hand. |
