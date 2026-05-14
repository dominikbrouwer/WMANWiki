---
title: "WMAN — Wireless Manufacturing"
subtitle: "Wissensdatei: Single Source of Truth für SPRIND-Antrag, Patente und wissenschaftliche Veröffentlichungen"
author: "Picum"
date: "Stand: 28. April 2026"
lang: de
documentclass: scrartcl
papersize: a4
fontsize: 11pt
geometry:
  - margin=2.5cm
toc: true
toc-depth: 3
numbersections: true
header-includes:
  - \usepackage{amsmath}
  - \usepackage{amssymb}
  - \usepackage{siunitx}
  - \usepackage{hyperref}
  - \hypersetup{colorlinks=true, linkcolor=blue, urlcolor=blue}
---

# Vorwort und Lesehinweise

## Zweck dieses Dokuments

Diese Datei ist die **zentrale Wissensbasis** des Projekts WMAN — *Wireless
Manufacturing*. Sie sammelt das gesamte derzeitig dokumentierte Wissen,
die getroffenen Designentscheidungen, die offenen Fragen, die mathematischen
Grundlagen und die strategischen Argumente an einem Ort.

Aus dieser Datei werden alle weiteren Dokumente destilliert:

- **Hauptantrag SPRIND** (in der Antragsformularform — bereits vorhanden in Arbeitsversion)
- **Anhang A** Detaillierte technische Systembeschreibung
- **Anhang B** Wissenschaftliche Abhandlung (Mathematik der DC-Resonanz, Mehrebenen-Kraftkompensation)
- **Anhang C** Simulationsergebnisse mit Diagrammen
- **Anhang D** Risikoregister
- **Anhang E** Detaillierter Arbeits- und Finanzierungsplan
- **Patent-Erfindungsmeldungen** (vier bis sechs Familien — siehe Kapitel 11)
- **Habilitationsschrift** (mittelfristig — siehe Kapitel 13)

## Lesehinweise

**Tiefenstufen pro Themenkomplex.** Wo möglich folgt jeder Block dieser
Struktur:

- **L1 — Kernidee** (1–2 Sätze, allgemeinverständlich → Quelle für Übersichtstexte)
- **L2 — Technische Beschreibung** (mehrere Absätze, Fachsprache aber ohne tiefe Mathematik → Quelle für Detailtexte und SPRIND-Anhang A)
- **L3 — Mathematik / Formeln** (Herleitungen, Verifikation, Quellen → Anhang B und Veröffentlichungen)
- **L4 — Patentkandidaten** (Anspruchsskizzen → Erfindungsmeldungen für Patentanwalt)

Nicht jeder Block hat alle vier Stufen. Ein Block, der nur eine Idee dokumentiert, hat oft nur L1.

**Quellenmarkierungen.** Jede Aussage wird mit einer Kurzmarke versehen:

- `[claude.md WPT]` — claude.md des 9-Gimbal-Tracking-Demonstrators
- `[claude.md Drake]` — claude.md des Drake-Simulationsprojekts der Bearbeitungsdrohne
- `[config.yaml]` — config.yaml des Drake-Simulationsprojekts
- `[VALIDATION.md]` — VALIDATION.md des Drake-Simulationsprojekts
- `[Antragsformular]` — Arbeitsversion SPRIND-Antrag
- `[Bild Draufsicht]` / `[Bild Seitenansicht]` / `[Bild Brücke]` — die hochgeladenen Renderings
- `[Sprachnachr.]` — Sprachnachrichten-Transkripte vom 28.04.2026
- `[DC-Theorem]` — `wman_resonance_theorem.md` aus früherer Sitzung
- `[Recherche]` — Webrecherche dieser Sitzung
- `[past chat]` — frühere Claude-Chats (mit Datum, sofern bekannt)
- `[neu]` — In dieser Sitzung neu festgelegt
- `[zu klären]` — Lücke, Antwort offen
- `[zu verifizieren]` — Aussage steht, müsste aber gegengeprüft werden

**Gestaltungselemente:**

- ⚠ Markiert Lücken und offene Fragen
- ✓ Markiert verifizierte und stabile Aussagen
- ✗ Markiert wissentlich falsche oder überholte Aussagen, die zur Vermeidung von Verwechslung dokumentiert sind
- ⊳ Markiert Auslegungsentscheidungen, die explizit getroffen wurden
- ⊕ Markiert Erweiterungspotential für später (Habilitation, Folgeprojekte)

## Versionierung

Diese Datei wird inkrementell erweitert. Bei größeren Änderungen einer
Auslegung wird der alte Wert mit ✗ markiert und der neue mit ✓ neben
einer Begründung. So bleibt die Entscheidungsgeschichte nachvollziehbar.

## Sprache

Die Datei ist auf Deutsch verfasst, weil SPRIND und die deutsche
Patentanmeldung deutsch sind. Englischsprachige Veröffentlichungen
werden später aus dieser Quelle übersetzt.

## Druckbarkeit

Die Datei ist Markdown mit Pandoc-LaTeX-kompatiblen Formeln (`$...$`
inline, `$$ ... $$` für Display). Sie kann zu jedem Zeitpunkt mit
einem Befehl der Form

```bash
pandoc wman_master.md -o wman_master.pdf --pdf-engine=xelatex \
  --toc --number-sections
```

zu einem typografisch sauberen PDF kompiliert werden. Im Markdown-
Preview von PyCharm, VSCode oder Obsidian ist sie direkt lesbar
(Formeln werden via MathJax/KaTeX gerendert).

\newpage
# 1 Vision und Kernnarrativ

## 1.1 Slogan und Vision (L1)

**WMAN — Wireless Manufacturing.** Die Logik des WLAN, übertragen auf
die Fertigung: WLAN hat den Datentransport vom Kabel befreit, WMAN
befreit die Fertigung von der Halle, von der Lieferkette, vom
vorbereiteten Ort. Was gebraucht wird, entsteht direkt dort, wo es
gebraucht wird. `[Antragsformular]`

Ein **Brückenmonument am Reichstag in Berlin** ist der erste sichtbare
Beweis: drei Meter Spannweite, ein Meter Breite, topologieoptimierter
Aluminium-Tragwerksabschnitt, im Flug gedruckt und gefräst.
`[Antragsformular] [Bild Brücke]`

## 1.2 Ausführliche Vision (L2)

Heute entsteht Wertschöpfung meist nur dort, wo große Fabrikhallen,
schwere Maschinen, Energie, Transport, Personal und Infrastruktur
bereits vorhanden sind. Was gebaut, repariert oder verändert werden
müsste, passiert deshalb meist nicht dort, wo der Bedarf ist, sondern
dort, wo die Voraussetzungen schon stehen. WMAN kehrt dieses Prinzip
um: Nicht der vorbereitete Ort bestimmt, was möglich ist, sondern der
Bedarf. `[Antragsformular]`

Den ersten Paradigmenwechsel hat Picum bereits seit 2017 industriell
bewiesen: **mobile bodengebundene Präzisionsroboter** für Materialabtrag
und Materialaufbau, die seit Jahren im realen Einsatz an
produktionskritischen Werkstücken arbeiten — der Sprung von "das
Bauteil muss zur großen Maschine" zu "die kleine Maschine kommt zum
Bauteil". `[past chat] [Antragsformular]`

WMAN ist der zweite Paradigmenwechsel: **fliegende Präzisionsfertigung**.
Der Sprung von "die Maschine kommt zum Bauteil über den Boden" zu
"die Maschine kommt zum Bauteil durch die Luft, ohne feste
Infrastruktur". `[Antragsformular]`

## 1.3 Die vier Kernfragen als Strukturträger (L1)

Die gesamte Antragsdramaturgie und damit auch diese Wissensdatei sind
auf vier offene Kernfragen aufgebaut, deren gemeinsame Lösung das
WMAN-Prinzip erst möglich macht: `[Antragsformular]`

1. **Wie übt ein fliegendes System präzise Kräfte aus?**
   → Mehrebenen-Kraftkompensations-Kaskade
   (Kapitel 6, 7)
2. **Wie positioniert es seinen Wirkpunkt präzise?**
   → 5-Achs-Präzisionskinematik mit aktiver TCP-Stabilisierung
   (Kapitel 5)
3. **Wie arbeitet es dauerhaft?**
   → Drahtlose Energieversorgung über Laserlink (WPT)
   (Kapitel 8)
4. **Wie versorgt es sich autonom mit Material?**
   → Versorgungsdrohne mit teleskopierbarem Materialrüssel
   (Kapitel 9)

## 1.4 Die langfristige Skalierungslinie (L1)

Über den ersten Demonstrator (Brückenmonument) hinaus sind drei
Skalierungsstufen sichtbar: `[Antragsformular]`

1. **Kurzfristig** — sichtbarer Beweis: Brückenmonument Berlin am Reichstag
2. **Mittelfristig** — erste Märkte: in-situ-Reparatur (DB Netz Weichen),
   Aerospace-Strukturreparatur, Großbauteilfinishing, AM-Nachbearbeitung
3. **Langfristig** — distributed manufacturing: Schwärme kleinster
   Fertigungseinheiten, Spin-offs Meer / Orbit / Mond / Mars
   (Programmable Matter)

## 1.5 Picum als Träger der Vision (L1)

Picum ist eine 2017 gegründete Ausgründung der Leibniz Universität
Hannover (EXIST-Forschungstransfer 2015). Zwei TRL-9-Systeme stehen
seit Jahren industriell im Einsatz: ein mobiler Fräsroboter (BART)
und ein mobiles Laser-Cladding-System (LISA). Beide funktionieren
in industriellen Werkhallen ohne klimatisierte Räume, an
produktionskritischen Werkstücken im siebenstelligen Investitionsbereich.
`[Antragsformular] [past chat]`

WMAN ist die nächste Stufe — strukturell als **separate Forschungseinheit**
geplant, mit Lizenzrechten zurück zur bestehenden Picum für die mobile
Bodenkomponente, um eine saubere Trennung zwischen industriellem
Kerngeschäft und SPRIND-finanzierter Sprunginnovationsforschung zu
gewährleisten. `[past chat]`

\newpage
# 2 Bezugszeichen und Nomenklatur

## 2.1 Hauptkomponenten (aus den Renderings)

Diese Bezugszeichen sind konsistent durch das gesamte Dokument und
sollen später so auch in die Patentschriften übernommen werden.

| Bezugszeichen | Bedeutung |
|---:|---|
| **1** | Hauptdrohne (Bearbeitungsdrohne, Octocopter, ~170 kg MTOW) |
| 1.1 | Bearbeitungskinematik (5-Achs, ~100 kg) |
| 1.2 | Bearbeitungshaube (Strömungskörper über der Kinematik) |
| 1.3 | Drohnenrahmen (4 Arme mit je 2 koaxialen Motoren) |
| 1.4 | Endeffektor-Propeller (zwei Propeller auf der RotX-Achswelle) |
| 1.5 | Spindel-Werkzeug-Einheit (Frässpindel mit Werkzeug) |
| 1.6 | Druckkopf (Wire-DED, alternativ zur Frässpindel) |
| 1.7 | Receiver-Einheit (LPC-Array, am Drohnenrahmen) |
| 1.8 | Akku- / Pufferkondensator-Bank (Zwischenkreis) |
| **2** | Versorgungsdrohne (Quadcopter, kleiner) |
| 2.1 | Teleskopierbarer Materialrüssel |
| 2.2 | Drahtspule (oder Pulvervorrat in späteren Stufen) |
| 2.3 | Drahtfördereinheit |
| **3** | Bodenstation (mehrere Laser-Emitter) |
| 3.1 | Faserlaser-Quelle |
| 3.2 | Strahlführung (Spiegel, Beam Expander) |
| 3.3 | Pointing-Gimbal je Emitter |
| 3.4 | Versorgungsanschluss (Netzanschluss, Kühlung) |
| **4** | Lasertracker (externes Messsystem für TCP-Pose) |
| **5** | Receiver-Optik (auf Drohne, Sammellinse / Apertur) |

`[Bild Draufsicht] [Bild Seitenansicht] [Sprachnachr.]`

## 2.2 Koordinatensysteme

| Symbol | Bedeutung |
|---:|---|
| $\mathcal{F}_W$ | Weltfestes Koordinatensystem (Ursprung an der Bodenstation) |
| $\mathcal{F}_D$ | Drohnenfestes Koordinatensystem (Ursprung im Drohnenschwerpunkt) |
| $\mathcal{F}_K$ | Kinematikbasis-Koordinatensystem (Ursprung an der Anbindung Drohne ↔ Kinematik) |
| $\mathcal{F}_T$ | Werkzeug-Koordinatensystem (TCP, Tool Center Point) |
| ${}^W \mathbf{T}_D$ | Pose der Drohne im Weltframe |
| ${}^D \mathbf{T}_T(q)$ | Pose des TCP relativ zur Drohne, abhängig von Achskoordinaten $q$ |
| ${}^W \mathbf{T}_T = {}^W \mathbf{T}_D \cdot {}^D \mathbf{T}_T(q)$ | Gesamttransformation |

`[reglererweiterung.md] [neu]`

## 2.3 Symbole für Massen, Trägheiten, Kräfte

| Symbol | Bedeutung | Wert (sofern festgelegt) |
|---:|---|---|
| $m_\text{ges}$ | Gesamtmasse Hauptdrohne (MTOW) | 170 kg `[claude.md Drake]` |
| $m_D$ | Drohnenmasse ohne Kinematik | 70 kg (Frame 25 + Elektronik 5 + Akku 30 + Motoren 8×1,2) `[config.yaml]` |
| $m_K$ | Kinematikmasse gesamt | 100 kg (Struktur 50 + bewegte Körper 50) `[config.yaml]` |
| $m_K^\text{bew}$ | Bewegte Kinematikmasse (für Newton-3-Bilanz) | 35 kg `[claude.md Drake]` |
| $m_{c,x}, m_{c,y}, m_{c,z}$ | Counter-Massen Linearachsen | 62,5 / 27,5 / 10 kg `[config.yaml]` |
| $I_{c,\text{rotx}}, I_{c,\text{roty}}$ | Trägheitsmomente Schwungausgleich | 0,09 / 0,04 kg·m² `[config.yaml]` |
| $T_\text{max}$ | Maximalschub gesamt | 4 × 740 N = 2960 N `[config.yaml]` |
| $T_\text{hover}$ | Hover-Schub | 1667 N (= 170 kg × 9,81) |
| $\bar F_\text{cut}$ | Mittlere Bearbeitungskraft | 10 N (Referenzfall HSM Alu) `[config.yaml]` |

## 2.4 Symbole Regelung und Sensorik

| Symbol | Bedeutung | Wert |
|---:|---|---|
| $f_s^\text{enc}$ | Abtastrate Achs-Encoder | 4000 Hz `[config.yaml]` |
| $f_s^\text{ctrl}$ | Controller-Rate Kinematik-Servo | 4000 Hz (Ziel, Beckhoff EtherCAT) ⚠ `[claude.md Drake]` |
| $f_s^\text{tcp}$ | Update-Rate TCP-Lasertracker | 200 Hz `[config.yaml]` |
| $f_s^\text{imu}$ | Update-Rate IMU | 1000 Hz `[config.yaml]` |
| $f_s^\text{att}$ | Update-Rate Drohnen-Lageregelung | 500 Hz `[config.yaml]` |
| $\text{BW}_\text{servo}$ | Bandbreite Kinematik-Servo | ~32 Hz (PT1, $T_C = 5$ ms) `[config.yaml]` |
| $\text{BW}_\text{att}$ | Bandbreite Drohnen-Lage | 15 Hz `[config.yaml]` |
| $\text{BW}_\text{pos}$ | Bandbreite Drohnen-Position | 2,5 Hz `[config.yaml]` |

## 2.5 Symbole Bearbeitung (Fräsen, DC-Theorem)

| Symbol | Bedeutung |
|---:|---|
| $D, R$ | Werkzeugdurchmesser, -radius |
| $z$ | Zähnezahl |
| $\beta$ | Helixwinkel |
| $a_p$ | Axiale Schnitttiefe |
| $a_e$ | Radiale Schnitttiefe (Eingriff) |
| $f_z$ | Vorschub pro Zahn |
| $v_c$ | Schnittgeschwindigkeit |
| $n$ | Drehzahl |
| $\varphi_p = 2\pi/z$ | Pitch-Winkel zwischen Schneiden |
| $\psi_\text{lag} = a_p \tan\beta / R$ | Helix-Lag-Winkel |
| $\varphi_\text{eng}$ | Eingriffswinkelbreite |

`[DC-Theorem]`

\newpage
# 3 Systemarchitektur — Übersicht

## 3.1 Komponenten und ihre Rollen (L1)

WMAN besteht aus drei räumlich getrennten Hauptkomponenten:

1. **Hauptdrohne (1)** — fliegende Plattform mit 5-Achs-Bearbeitungs­kinematik.
   Sie ist der eigentliche Wirkkörper: sie führt das Werkzeug an die
   Bearbeitungsstelle, übt Kräfte aus, hält den Wirkpunkt im Raum
   stabil. `[Bild Seitenansicht]`

2. **Versorgungsdrohne (2)** — kleinerer Quadcopter, der seitlich
   außerhalb des Downwash der Hauptdrohne fliegt und Material
   (Schweißdraht im ersten Aufbau) über einen teleskopierbaren Rüssel
   (2.1) liefert. `[Sprachnachr.]`

3. **Bodenstation (3)** — stationäre Anlage mit mehreren Faserlaser-Quellen.
   Sie versorgt die Hauptdrohne über drahtlose Energieübertragung
   (Laser → LPC) und kommuniziert mit allen Flugkomponenten. Ein
   externer **Lasertracker (4)** liefert die TCP-Pose im Weltframe.
   `[Bild Draufsicht]`

## 3.2 Energie- und Materialfluss (L2)

```
                         BODENSTATION (3)
                              |
                              | Faserlaser 1064–1080 nm
                              | (mehrere Strahlen, getrackt)
                              |
                              v
          +-------------------------------------+
          |       HAUPTDROHNE (1)               |
          |                                     |
          |  Receiver/LPC (1.7) -> 100-V-Bus    |  <-- VERSORGUNGSDROHNE (2)
          |       |                             |       Drahtnachschub
          |       |--> Hauptmotoren (Hover)     |       über Rüssel (2.1)
          |       |--> Servomotoren Kinematik   |
          |       |--> Bordnetz (Avionik)       |
          |       |--> Druckkopf (1.6) elek.    |
          |                                     |
          |  Kinematik (1.1) -> TCP             |
          +------------------+------------------+
                             |
                             | mechanische Wirkkraft
                             |
                             v
                         WERKSTÜCK
```

`[Sprachnachr.] [neu]`

## 3.3 Drei Subsysteme — drei claude.md-Welten (L1)

Das Gesamtsystem hat zwei Engineering-Subsysteme, die unabhängig
voneinander entwickelt und jeweils mit einer eigenen Code-Basis
ausgestattet sind:

- **Subsystem A — WPT-Tracking-Demonstrator (Bodenseite).**
  9-Gimbal-Tisch-Demonstrator mit Kameratracking, AprilTag-
  Kalibrierung, Pointing-Regelung. Das ist die *Bodenseite* der
  Energieübertragung im Kleinmaßstab. `[claude.md WPT]`

- **Subsystem B — Bearbeitungsdrohne-Simulation (Drohnenseite).**
  Drake/pydrake-Modell der 170-kg-Drohne mit 100-kg-Kinematik
  inklusive Regelungsarchitektur, Massenausgleich, Endeffektor-
  Propellern und CAM-Feedforward. `[claude.md Drake] [config.yaml]
  [VALIDATION.md] [reglererweiterung.md]`

Die beiden Subsysteme adressieren komplementäre Fragen und sind
für SPRIND beide als Beleg "Kernteile sind validierbar
unterscheidbar" wertvoll.

## 3.4 Abgrenzung was WMAN nicht ist (L1)

Damit Missverständnisse später vermieden werden:

- **WMAN ist nicht** *aerial AM mit leichten Materialien* — Kunststoff
  oder Zementschaum sind keine industriell relevanten Strukturmaterialien.
  Mirko Kovač / Imperial machen das, das ist nicht unser Wettbewerb.
  `[Antragsformular] [past chat]`
- **WMAN ist nicht** *Drohne mit Saugnapf-Andocken*. ETH Zürich macht
  das (150 N Andocken). Aus unserer Sicht keine zukunftsfähige
  Architektur — konstruktiv aufwendig, einschränkend in
  Bauteilgeometrie und Zugänglichkeit. `[Antragsformular]`
- **WMAN ist nicht** *Hilfsenergie für Drohnen*. WPT existiert in der
  Forschung (DARPA POWER, NRL, LaserMotive), aber stets nur als
  Energiequelle für Standard-Drohnenmissionen. WMAN nutzt WPT zur
  Versorgung einer industriellen Fertigungsmaschine im Flug — das ist
  qualitativ etwas anderes. `[Recherche]`

\newpage
# 4 Hauptdrohne (Bezugszeichen 1)

## 4.1 Übersicht und Auslegungsgröße (L1)

Die Hauptdrohne ist ein **koaxialer Octocopter** der **DJI-FlyCart-100-Klasse**
(oder vergleichbarer Heavy-Lift-Multikopter) mit einer MTOW von **170 kg**.
In der konsolidierten WMAN-Auslegung verteilt sich diese Masse auf **60 kg
Drohnenstruktur**, **30 kg Pufferakku** und **100 kg Bearbeitungskinematik
+ Counter-Massen** (siehe Kapitel 21 Auslegungskette für die kausale
Ableitung). Die Drohne ist als mobiles Bett einer 5-Achs-Werkzeugmaschine
konzipiert — nicht als klassischer Multikopter. `[neu] [DJI FC100 Spec]`

## 4.2 Trägerplattform — DJI FlyCart 100 als Referenz (L2)

⊳ **Auslegungsentscheidung:** Als **Trägerplattform** der WMAN-
Bearbeitungsdrohne kommt ein industrieller Heavy-Lift-Multikopter zum
Einsatz. Als **Referenzplattform für Phase 1–3** dient die **DJI FlyCart 100**
(FC100), eine seit Mitte 2025 kommerziell verfügbare 170-kg-MTOW-Drohne
mit 100 kg Nutzlastkapazität (Single-Battery-Modus) und 1,575 m
Propellerdurchmesser. In **Phase 4–5** wird auf Basis der gewonnenen
Erkenntnisse eine optimierte WMAN-spezifische Plattform entwickelt, in der
die Bearbeitungskinematik strukturell integriert ist (statt als Nutzlast
unten dran zu hängen). `[neu] [Recherche DJI FC100]`

**Begründung:**

- **Ausgereifte Industriekomponente:** Drohne, Akku, Lade­infrastruktur,
  ESCs, Avionik sind kommerziell verfügbar und industriell erprobt
- **Sprunginnovation ist die Bearbeitung im Flug, nicht der Multikopter:**
  Die Forschungsmittel werden auf das wirklich Neue konzentriert
- **6–12 Monate Entwicklungszeit gespart** in Phase 1
- **Eigene Optimierung später:** Wenn klar ist, was wirklich nötig ist,
  wird in Phase 4–5 eine maßgeschneiderte Plattform entwickelt

## 4.3 DJI-FC100-Spezifikation (Realitätsabgleich) (L3)

Verifizierte Spezifikationen aus DJI-Datenblättern, Stand Dezember 2025:
`[Recherche]`

| Parameter | Wert |
|---|---|
| **MTOW (Performance Spec)** | **170 kg** |
| MTOW (regulatorisch in DE/EU) | 149,9 kg |
| **Drohne leer (mit Winch-System)** | **60,2 kg** ohne Akku/Cargo/Cable |
| Konfiguration | 4 Arme × 2 koaxiale Motoren = 8 Motoren |
| **Propellerdurchmesser** | **62 inch = 1,575 m** (Carbon-Faser) |
| ESC | 420 A pro Arm |
| Drohnen-Diagonale (entfaltet) | 3,22 m × 3,22 m |
| Akku DB2160 (Stück) | **14,7 kg, 41 Ah @ 52 V = 2,13 kWh** |
| Single-Battery-Konfiguration | 1 Akku, max. 100 kg Nutzlast (Notfall), 80 kg regulär |
| Dual-Battery-Konfiguration | 2 Akkus = 29,4 kg, 4,26 kWh, max. 65–85 kg Nutzlast |
| **Hover-Zeit (Dual, MTOW 149,9 kg)** | **12 min** |
| Implizite Hover-Leistung | **~17 kW elektrisch** (aus Energie/Zeit) |
| IP-Schutzklasse | IP55 |
| Wind-Resistenz | bis 12 m/s |
| Service-Höhe | bis 6.000 m MSL |
| Listenpreis (Basis) | ab ~12.500 USD |

⊳ **WMAN-Konfiguration:** Single-Battery-Mode, 100 kg "Nutzlast" =
Bearbeitungskinematik. Damit volles MTOW von 170 kg ausgenutzt.

## 4.4 Massenbilanz WMAN-Drohne (L2)

| Position | Masse [kg] | Quelle |
|---|---|---|
| Drohne leer (FC100-Klasse, ohne Akku/Cable/Hook) | 60,0 | DJI-Spec |
| Pufferakku DB2160 (Single-Battery-Mode) | 14,7 | DJI-Spec |
| Reserve Drohnenanteil (Cable, Adapter, WPT-Receiver, etc.) | 5,3 | Reserve |
| **Drohnenanteil gesamt** | **80,0** | |
| Bearbeitungskinematik mit Counter-Massen | 100,0 | Kapitel 21 |
| Strukturelle Anbindung Kinematik-Drohne | (in 100 kg enthalten) | |
| **Gesamt MTOW** | **180,0** | |

⚠ **Hinweis:** Damit liegen wir 10 kg über der Performance-MTOW von 170 kg.
Drei Optionen: (a) Bearbeitungskinematik leichter konstruieren (Innenpaket-
Reserve aus Kapitel 21 nutzen), (b) Akku weglassen und nur WPT betreiben
(–14,7 kg, aber keine Notlandungsreserve), (c) Plattform leicht über­dimensionieren
in Phase 4–5. → Wird in der Konstruktionsphase entschieden.

⊳ **Pragmatische Phase-1-Lösung:** Konfiguration mit **170 kg MTOW**
behalten, die 10 kg Differenz aus dem Innenpaket der Kinematik
zurückgewinnen (siehe Kapitel 21.10 — Sensitivitätsanalyse zeigt, dass
1 kg Innenpaket-Reduktion = 8 kg Gesamtmasse).

## 4.5 Hover-Leistungsbilanz (L3)

Die ideale Schwebeflugleistung folgt aus der Aktuator-Scheiben-Theorie
(Momentum Theory). Bei einer koaxialen Konfiguration wirken die zwei
übereinander­liegenden Propeller hydrodynamisch wie *eine* Aktuatorscheibe.
Mit dem **DJI-FC100-Propellerdurchmesser von 1,575 m**:

$$
A_\text{eff} = n_\text{Arme} \cdot \pi \left(\frac{D_\text{prop}}{2}\right)^2
= 4 \cdot \pi \cdot 0{,}7875^2 = 7{,}79~\text{m}^2
$$

Mit Schub $T = m \cdot g = 170 \cdot 9{,}81 = 1668$ N:

$$
P_\text{ideal} = \sqrt{\frac{T^3}{2 \rho A_\text{eff}}}
= \sqrt{\frac{1668^3}{2 \cdot 1{,}225 \cdot 7{,}79}}
\approx 15{,}6~\text{kW}
$$

Mit realistischen Verlustfaktoren — FoM = 0,75, $\eta_\text{coax}$ = 0,85,
$\eta_\text{motor}$ = 0,82, +1 kW Avionik:

$$
P_\text{el,hover} \approx \frac{P_\text{ideal}}{\text{FoM} \cdot \eta_\text{coax} \cdot \eta_\text{motor}} + 1~\text{kW}
\approx \mathbf{31~\text{kW}}
$$

✓ **Realitätsabgleich DJI FC100:** Aus der Hover-Zeit von 12 min mit 4,26 kWh
Akku-Energie folgt eine reale Hover-Leistung von **~17 kW** bei MTOW 149,9 kg.
Mit DJI-typischer hoher Aerodynamik-Effizienz (FoM × η_motor ≈ 0,76 statt
0,52 in unserer konservativen Auslegung) ergibt das ein konsistentes Bild.
**Die WMAN-Auslegung mit 31 kW ist konservativ und enthält Reserve.**

✗ **Korrigiert gegenüber früheren Versionen dieses Dokuments:**
Frühere Auslegung mit 0,71 m Propeller (aus `[claude.md Drake]` und
`[config.yaml]`) führte zu 67 kW Hover-Leistung — das war ein zentraler
Auslegungsfehler. Bei 170 kg MTOW braucht man die DJI-Klasse-Propeller,
sonst kollabiert die Energiebilanz und die WPT-Bodenstation würde 450 kW
Wallplug benötigen statt der korrekten ~190 kW. Korrektur dokumentiert in
Versionsgeschichte (Kapitel 22). `[neu, Korrektur 2026-04-30]`

## 4.6 Stromprofil im 100-V-Bus (L2)

Bei einem 100-V-DC-Bus zieht die Drohne im Hover dauerhaft etwa **310 A**
(31 kW / 100 V). Das ist deutlich entspannter als die früher angenommenen
670 A. Konsequenzen für die Auslegung:

- Stromschienen mit moderatem Querschnitt (50–70 mm² Cu)
- ESCs mit ≥ 200 A Spitzenleistung pro Arm
- Anti-Spark-Steckverbinder Standard für Heavy-Lift-Drohnen
- Pufferkondensator auf Bus-Ebene (kurze Stromspitzen abfangen)

DJI verwendet bei der FC100 **420 A ESCs pro Arm** — das ist die
industrielle Auslegung mit großzügiger Reserve und kompatibel mit
der WMAN-Last.

## 4.7 Drohnen-DC-Lastprofil (L3)

Drei typische Lastregime der Bearbeitungsdrohne:

| Regime | Hover | Servomotoren | Druckkopf | Bordnetz | Reserve | **Gesamt** |
|---|---:|---:|---:|---:|---:|---:|
| A — Nur Hover | 31 | 0 | 0 | 1 | 2 | **34 kW** |
| B — Hover + Bearbeitung | 31 | 1,5 | 1,5 | 1 | 2 | **37 kW** |
| C — Spitzenlast (Bahnbeschl. + DED voll) | 31 | 3 | 2 | 1 | 2 | **39 kW** |

⊳ **Auslegungswert für WPT:** **~35 kW** kontinuierliche Drohnen-DC-Last
für stationären Bearbeitungs­betrieb. Spitzenlasten von 40 kW über kurze
Zeit (≤ 30 s) werden aus dem Pufferakku gedeckt; der Akku wird in
Wartephasen aus der Über­dimensionierung der WPT nachgeladen.

## 4.8 Sensorik und Regelung der Drohne (L2)

Die Pose der Drohne wird **nicht direkt** gemessen (kein RTK-GPS, kein
Innenraum-Trackingsystem auf 10 µm Genauigkeit), sondern indirekt über
die externe Messung der TCP-Pose plus die Kinematik-Achsencoder
zurückgerechnet. Dieser Ansatz ist eine bewusste Designentscheidung
und nutzt die Tatsache, dass der TCP am Werkstück steht und dort gut
zugänglich gemessen werden kann (Lasertracker oder vergleichbar).
`[claude.md Drake]`

| Sensor | Auflösung | Update-Rate | Latenz |
|---|---|---|---|
| TCP-Pose extern (Lasertracker) | 10 µm | 200 Hz | 1 ms |
| Achs-Encoder | 0,1 µm | 4000 Hz | 0,25 ms |
| IMU (Gyro/Accel) | 0,01 °/s, 0,01 m/s² | 1000 Hz | 0,5 ms |
| Spindelstrom | — | 1000 Hz BW | 0,5 ms |

`[config.yaml]`

Die Drohnenpose ergibt sich indirekt:

$${}^W \mathbf{T}_D = {}^W \mathbf{T}_T \cdot \big({}^D \mathbf{T}_T(q)\big)^{-1}$$

mit ${}^W \mathbf{T}_T$ aus Lasertracker und $q$ aus den Achs-Encodern.
Der EKF fusioniert das mit IMU-Daten. `[claude.md Drake]`

Bandbreitenstaffelung der Regelung: `[config.yaml]`

| Schleife | Bandbreite | Update-Rate |
|---|---|---|
| Drohnen-Position | 2,5 Hz | 200 Hz (TCP-getrieben) |
| Drohnen-Lage (Attitude) | 15 Hz | 500 Hz |
| Kinematik-Servo (PT1) | ~32 Hz ($T_C = 5$ ms) | 4000 Hz (Ziel) |
| Spindelstrom-Beobachter | ~1 kHz | 1000 Hz |

⚠ **Versionsstand:** Im `[config.yaml]` steht die Controller-Rate für
den Kinematik-Servo aktuell auf 2000 Hz; in `[claude.md Drake]` ist
die Anhebung auf 4000 Hz (Beckhoff EtherCAT 250 µs Standard) als
Phase-2+-Entscheidung dokumentiert. Für die Wissensdatei gilt der
Zielzustand 4000 Hz. Die Drake-config wird beim nächsten Sweep
nachgezogen.

\newpage
# 5 Bearbeitungskinematik (Bezugszeichen 1.1)

## 5.1 Aufbau und Topologie (L1)

Unter der Drohne hängt eine **fünfachsige Bearbeitungskinematik** mit
drei Linearachsen (X, Y, Z) und zwei Rotationsachsen (B, C) in
**ISO-Notation**:

- **B-Achse** = Drehung um die Y-Achse (innerste Drehachse, dreht das Werkzeug)
- **C-Achse** = Drehung um die Z-Achse (mittlere Drehachse, dreht B + Werkzeug)

Die Linearachsen sind als spielfreie **Linear-Direkt-Antriebe** (Beckhoff
AL8000-Klasse oder vergleichbar) ausgeführt, die Rotationsachsen als
Direktantriebe. `[claude.md Drake] [neu, ISO-Konvention]`

⊳ **Auslegungsentscheidung Achs-Konvention:** Die Drake-config-Datei
verwendete intern "RotX = A, RotY = B"; korrekt nach ISO sind aber
**B = Drehung um Y, C = Drehung um Z**. Im Master-Dokument konsequent
ISO-Notation verwendet. `[neu]`

Die kinematische Kette von außen (Drohne) nach innen (Werkzeug):

```
Drohne (Floating Base, ~80 kg incl. Akku)
  |
  Strukturträger an Drohne (7,6 kg, fest)
  |
  X-Achse (linear, 5 kg + Counter-X 46,2 kg, bewegt in X)
  |
  Y-Achse (linear, 3 kg + Counter-Y 20,6 kg, bewegt in X+Y)
  |
  Z-Achse (linear, 2 kg + Counter-Z 8,8 kg, bewegt in X+Y+Z)
  |
  C-Achse (Drehung um Z, 2 kg)
  |
  B-Achse (Drehung um Y, 2 kg)
  |
  Spindel (2,5 kg)
  |
  Werkzeug + HSK25E-Halter (0,3 kg)
  |
  TCP
```

**Vollständige kausale Auslegung im Großkapitel 22 (Auslegungskette).**

## 5.2 Achsspezifikationen (L2)

| Achse | Typ | Verfahrweg | Bemerkung |
|---|---|---|---|
| X | Linear-Direkt | ±250 mm | Beckhoff AL8090 oder vergleichbar |
| Y | Linear-Direkt | ±250 mm | Beckhoff AL8060 oder vergleichbar |
| Z | Linear-Direkt | ±250 mm | Beckhoff AL8050 oder vergleichbar |
| **C** (Dreh um Z) | Rotativ Direktantrieb | ±100° | Hohlwellenmotor |
| **B** (Dreh um Y, innen) | Rotativ Direktantrieb | ±100° | Hohlwellenmotor, mit Spindel integriert |

X und Y sind **orthogonal** angeordnet — ein Detail, das in frühen
Modellversionen häufig falsch implementiert wurde und in `[claude.md Drake]`
explizit als "häufiger Fehler" markiert ist.

| Linearmotor-Parameter | Wert (Auslegungs-Größenklasse) |
|---|---|
| Hersteller | Beckhoff AL8000-Familie (oder vergleichbar) |
| Dauerkraft pro Achse | 200–600 N (achs­abhängig) |
| Max. Beschleunigung | 1 g (= 9,81 m/s²) Auslegungswert (siehe Kap. 22) |
| Max. Geschwindigkeit | bis 5 m/s |
| Servo-Bandbreite (PT1) | ~32 Hz ($T_C = 5$ ms) |
| Encoder-Auflösung | 0,1 µm |
| Encoder-Update-Rate | 4000 Hz |
| Controller-Update (Ziel) | 4000 Hz (Beckhoff EtherCAT 250 µs) |

⊳ **Auslegungsentscheidung Linearmotor statt Kugelgewindetrieb:**
spielfrei, verschleißfrei, höhere Dynamik, höhere Bandbreite (50–80 Hz
statt 30 Hz) — wesentlicher Beitrag zur erreichbaren TCP-Genauigkeit.
`[claude.md Drake]`

## 5.3 Massenausgleich — Grundprinzip (L1)

Eine fliegende Werkzeugmaschine darf der Drohne keine Reaktionskräfte
aufzwingen, die diese mit ihrer 15 Hz Lageregelungs-Bandbreite nicht
kompensieren kann. Deshalb hat **jede Linearachse einen aktiven
Massenausgleich**, der die Newton-3-Reaktionskraft am Entstehungsort
eliminiert: `[Sprachnachr.] [neu]`

**Zwei Bedingungen müssen gleichzeitig erfüllt sein:**

**Bedingung A — Newton-3-Eliminierung (Kraft).**
Wenn ein Wagen mit Masse $m_w$ und Beschleunigung $a$ bewegt wird, wirkt
auf den Träger eine Reaktion $-m_w a$. Eine **Counter-Masse** $m_c$ mit
Beschleunigung $a_c$ in entgegengesetzter Richtung kompensiert dies, wenn:

$$
m_w \cdot a + m_c \cdot a_c = 0
$$

Bei **gleichem Hub und gegenläufiger Eigengeschwindigkeit** (konstruktiv
einfachste Ausführung) folgt $a_c = -a$ und damit $m_c = m_w$.

**Bedingung B — Schwerpunktinvarianz (Position).**
Der Gesamt-Schwerpunkt bleibt im Verlauf der Bewegung konstant. Wenn
Bedingung A erfüllt ist und das System zu Beginn ruht, folgt B automatisch.

## 5.4 Massenausgleich — kausale Auslegung (L3)

Die Counter-Masse pro Achse ergibt sich rekursiv aus *allen Massen, die
die Achse beschleunigen muss* — eigene Wagenmasse plus alles, was darauf
sitzt (innere Achsen, deren Wagenmassen UND deren Counter-Massen):

$$
m_{c,i} = m_{w,i} + \sum_{j \in \text{children}(i)} \big( m_{w,j} + m_{c,j} \big)
$$

Bei der WMAN-Auslegung mit 3 Linearachsen ergibt sich (volle Rechnung im
Kapitel 21):

| Counter | Wert | Begründung |
|---|---|---|
| **$m_{c,Z}$** | **8,8 kg** | Z-Wagen (2) + Innenpaket (B+C+Spindel+Werkzeug = 6,8) |
| **$m_{c,Y}$** | **20,6 kg** | Y-Wagen (3) + Z-Subbaum (8,8) + Counter-Z (8,8) |
| **$m_{c,X}$** | **46,2 kg** | X-Wagen (5) + Y-Subbaum (20,6) + Counter-Y (20,6) |
| **Summe Counter** | **75,6 kg** | |

✗ **Korrigiert gegenüber `[config.yaml]`:** Dort sind die Counter-Werte
10 / 27,5 / 62,5 kg = 100 kg ohne saubere kausale Ableitung — Schätzwerte
für die Drake-Simulation. Die WMAN-Auslegung verwendet die rekursive
Newton-3-Bilanz mit den Werten 8,8 / 20,6 / 46,2 kg = 75,6 kg.
`[neu, Korrektur 2026-04-30]`

**Konstruktive Realisierung — zwei Varianten zur späteren Wahl:**

| Variante | Beschreibung | Vorteile | Nachteile |
|---|---|---|---|
| **V1 — Mechanisch gekoppelt** | Wagen und Counter über Riemen verbunden, ein Antrieb für beide | Newton-3 passiv mechanisch garantiert; weniger Antriebe | Riemenspiel/-dehnung kann Newton-3 stören; großer Antrieb erforderlich |
| **V2 — Entkoppelt mit zwei Antrieben** | Wagen und Counter haben separate Linearmotoren, regelungstechnisch synchronisiert | Kein Riemenspiel; zwei kleinere Motoren statt eines großen | Reglerfehler kann Newton-3 stören |

⊳ **Empfehlung:** Variante 2 ist konstruktiv stimmiger mit
Linear-Direkt-Antrieben — finale Entscheidung erst in der
Konstruktionsphase. `[neu]`

**Rotatorische Achsen B und C** (Kapitel 5 Drehmoment­auslegung): siehe
Kapitel 21.8 für Trägheits­momente und Kompensations­strategie.

## 5.5 CoM-Zentrierung als Zusatzmechanismus (L2)

Über den Massenausgleich der einzelnen Achsen hinaus fliegt die Drohne
*aktiv* so, dass der **Gesamt-Schwerpunkt unter dem Schubzentrum bleibt**.
Damit reduziert sich das Kippmoment durch verschobene Achsen von etwa
209 Nm auf nahezu null — übrig bleibt nur das Bearbeitungs­kraftmoment,
das ohnehin durch die Endeffektor-Propeller (siehe Kapitel 7)
behandelt wird. `[claude.md Drake]`

Die Implementierung erfolgt über einen Feedforward-Pfad:

$$
\mathbf{x}_{D,\text{soll}} = -\frac{1}{m_\text{ges}} \sum_i m_i \mathbf{x}_i
$$

wobei $\mathbf{x}_i$ die aktuelle Position der einzelnen bewegten
Körper $i$ ist. Die Drohne fliegt also der Schwerpunktsverlagerung
nach. `[claude.md Drake]`

## 5.6 RotX/RotY als hochfrequente TCP-Kompensatoren (L3)

⊳ **Eine wichtige Phase-1-Entscheidung:** Die Rotationsachsen werden
nicht nur zur *Werkzeugausrichtung* eingesetzt, sondern zusätzlich als
**hochfrequente TCP-Positionskompensatoren**.

Hintergrund: Die Linearachsen X/Y erzeugen über Newton 3 spürbare
Reaktionskräfte auf die Drohne (auch mit Counter-Massen sind kleine
Restkräfte da). RotX/RotY dagegen erzeugen nur Mikro-Drehmomente
(~500× kleiner als die entsprechende X-Kraft) — sie sind
"newtonisch billig". `[claude.md Drake]`

Die Linearisierung für kleine Winkel:

$$
\delta\theta = -\delta x_\text{tcp} / L
$$

mit Hebelarmen $L_\text{roty} \approx 0{,}2$ m (RotY-Drehung erzeugt
TCP-Bewegung in X-Richtung) und $L_\text{rotx} \approx 0{,}325$ m
(RotX → Y). Für $|\delta\theta| < 5°$ ist der Linearisierungsfehler
< 0,4 %. `[claude.md Drake]`

⚠ **Phase-1-Beschränkung:** Diese Ausnutzung gilt streng nur für
2,5D-Taschenbearbeitung mit senkrechtem Werkzeug (RotX ≈ 0, RotY ≈ 0).
Für allgemeine 5-Achs-Bahnen muss das *vollständige Jacobi*
$\Delta q = J^{-1} \Delta x_\text{task}$ verwendet werden, damit
Position UND Orientierung korrekt bleiben. Andernfalls entstehen bei
geneigtem Werkzeug Orientierungsfehler proportional zum
Kompensationswinkel. → Phase-2-Implementierung. `[claude.md Drake]`

\newpage
# 6 DC-Resonanz-Prozessauslegung beim Fräsen

## 6.1 Kernidee (L1)

Beim Helix-Schaftfräsen wird die **resultierende Schnittkraft im
Werkzeug-Koordinatensystem zeitlich konstant** (DC), wenn die
Helix-Lag-Bedingung in einer Telescoping-Sum-Form erfüllt ist. Das
bedeutet: keine harmonischen Anteile in der Schnittkraft, keine
Anregung der Drohne im kritischen Frequenzfenster, keine Kraftpulse,
die dynamisch kompensiert werden müssten.

Diese Erkenntnis ist mathematisch streng formuliert und numerisch
verifiziert in der Sitzungs-Datei `wman_resonance_theorem.md`.
`[DC-Theorem]`

## 6.2 Theorem in Kurzform (L2)

Für einen Helix-Schaftfräser mit $z$ Schneiden, Helixwinkel $\beta$,
Werkzeugradius $R$, axialer Schnitttiefe $a_p$ und radialer Schnitttiefe
$a_e$ (mit zugehörigem Eingriffswinkelbereich $\varphi_\text{eng}$)
gilt: Die Schnittkraft ist DC, wenn der Helix-Lag-Winkel ein
ganzzahliges Vielfaches des Pitch-Winkels ist *und* der
Eingriffswinkel kleiner ist als der Helix-Lag-Winkel:

$$
\boxed{
\psi_\text{lag} = \frac{a_p \tan\beta}{R} = k \cdot \varphi_p,
\qquad k \in \mathbb{N}^+,
\qquad \varphi_\text{eng} \leq \psi_\text{lag}
}
$$

mit $\varphi_p = 2\pi/z$. `[DC-Theorem]`

## 6.3 Verifizierter Auslegungsfall (L3)

Aluminium-Schaftfräsen für AlSi10Mg-Substrate (typisch L-PBF-Druckteile),
$D = 10$ mm, $z = 6$ Schneiden, Standardwerkzeug $\beta = 50°$:

| Parameter | Wert |
|---|---|
| $\psi_\text{lag} = a_p \tan\beta / R$ | $4{,}4 \cdot \tan(50°) / 5 = 1{,}049$ rad |
| $\varphi_p = 2\pi / z$ | 1,047 rad |
| $\psi_\text{lag} / \varphi_p$ | 1,002 ≈ **k = 1** ✓ |
| $a_e = 0{,}205$ mm → $\varphi_\text{eng}$ | ≈ 0,287 rad |
| $\varphi_\text{eng} \leq \psi_\text{lag}$ | 0,287 ≤ 1,049 ✓ |
| Vorschub pro Zahn $f_z$ | 0,010 mm |
| Schnittgeschwindigkeit $v_c$ | 700 m/min |
| Drehzahl $n$ | 22.282 1/min |
| **Mittlere Kraft** $|\bar F|$ | **26,7 N** |
| **Ripple (1. Harmonische)** | **0,15 N** = **0,56 % von $\bar F$** |
| Zahn-Eingriffsfrequenz $f_t$ | 2228 Hz |

Das ist ein industriell sehr realistischer Prozess (HSM-Strategie für
Aluminium), der zugleich theorem-gerecht ausgelegt ist.
`[DC-Theorem]`

## 6.4 Auswirkung auf die Drohne (L3)

Die erste Harmonische der Schnittkraft hat eine Amplitude von 60 mN
bei einer Frequenz von 2228 Hz. Bei einer Drohnenmasse von 170 kg
ergibt das eine TCP-Auslenkung von:

$$
\Delta x = \frac{F_1}{m \omega^2}
= \frac{0{,}060}{170 \cdot (2\pi \cdot 2228)^2}
\approx 1{,}8 \cdot 10^{-12}~\text{m} = \mathbf{1{,}8~\text{pm}}
$$

Das ist *sub-atomar*. Praktisch heißt das: die Drohne sieht von der
DC-ausgelegten Schnittkraft *gar nichts*. Der harmonische Anteil ist
nicht reduziert — er ist *eliminiert*. `[DC-Theorem]`

## 6.5 Patentkern (L4)

Schutzgegenstand wäre eine **Verfahrensauslegung für Fräsprozesse**, die
für gegebene Werkzeuggeometrie ($D$, $z$, $\beta$) und gegebenes
Material die Schnittparameter ($a_p$, $a_e$, $f_z$, $v_c$) so wählt,
dass:

1. die Helix-Lag-Bedingung $\psi_\text{lag} = k \varphi_p$ erfüllt ist
   (Telescoping Sum, exakte Auslöschung der Harmonischen),
2. die Eingriffsbreite $\varphi_\text{eng} \leq \psi_\text{lag}$
   eingehalten wird, sodass die Telescoping Sum vollständig ist,
3. das resultierende Kraftspektrum in einem definierten Sinn DC ist.

⊕ **Wichtig:** Dieses Patent ist auch *ohne* Drohne wertvoll. Es kann
bei jedem Werkzeugmaschinenkontext eingesetzt werden, in dem
Harmonik-Reduktion gewünscht ist (Mikro­bearbeitung, Präzisionsteile,
schwingungsempfindliche Werkstücke). Es ist deshalb potenziell als
*eigenes Lizenz­geschäft* wertvoll. `[neu]`

⚠ **Patentlandschaft prüfen:** Variable-Helix-Werkzeuge sind bekannt
(Sandvik, Iscar — werden für Chatter-Suppression benutzt). Die
Telescoping-Sum-Bedingung mit dem Schluss "DC-Kraft bei geeigneter
$\varphi_\text{eng}$-Wahl" ist nach unserer Recherche neu. Ein
Patentanwalt sollte vor Anmeldung den Stand der Technik
(Altintas-Schule, Sandvik-Patente) prüfen.

## 6.6 Habilitationsbeitrag (L1)

Das DC-Theorem ist **der erste eigenständige wissenschaftliche
Beitrag** des Habilitations­vorhabens — analytisch hergeleitet,
numerisch verifiziert (Altintas-Modell mit $z \cdot 1000$ Stützstellen
über mindestens drei Werkzeug­umdrehungen), publikationsfähig in
*CIRP Annals*, *International Journal of Machine Tools and Manufacture*
oder vergleichbaren Top-Journalen. `[DC-Theorem]`

\newpage
# 7 Mehrebenen-Kraftkompensations-Kaskade

## 7.1 Kernidee (L1)

Eine fliegende Werkzeugmaschine kann industrielle Präzision nur
erreichen, wenn die Bearbeitungskräfte das fliegende System gar nicht
erst signifikant erreichen. Der Lösungsansatz ist eine **Kaskade aus
vier Ebenen** — jede Ebene reduziert die zur nächsten Ebene
durchgereichte Kraft um eine Größenordnung. `[Sprachnachr.] [claude.md Drake]`

## 7.2 Die vier Ebenen (L2)

**Ebene 1 — DC-Prozessauslegung** (Kapitel 6).
Der harmonische Anteil der Schnittkraft wird *durch die Wahl der
Schnittparameter* eliminiert. Die Drohne sieht keine
Anregungs­frequenzen aus dem Schneiden­eingriff. Übrig bleibt der
DC-Anteil $\bar F_\text{cut}$.

**Ebene 2 — Endeffektor-Propeller** (Bezugszeichen 1.4).
Zwei Propeller, montiert auf der RotX-Achswelle (also unmittelbar am
TCP), erzeugen aktiv eine Gegenkraft $T_\text{aux}(t) = -\bar F_\text{cut}(t)$.
Das ist der **Kraftkurzschluss am Entstehungsort**: die
Bearbeitungs­kraft entsteht und vergeht innerhalb eines geschlossenen
Mechanismus von wenigen Zentimetern Größe; die Drohnen­plattform sieht
nur die Eigen­anteile (Eigengewicht, kleine Trägheits­terme) der
Hilfsrotor-Einheit. Diese Ebene wird durch **Vorsteuerung** angesteuert
(CAM-Bahn ist bekannt → Eintauchzeitpunkt vorhersagbar →
Hilfs­rotor fährt vor *bevor* die Kraft kommt).
`[Sprachnachr.] [claude.md Drake]`

**Ebene 3 — Massenausgleich der Kinematik** (Kapitel 5).
Die Bewegung der Linear- und Rotations­achsen erzeugt Reaktions­kräfte
und -momente auf die Drohne. Diese werden durch *paarweise Gegenmassen*
(linear) und *gegenläufige Schwung­massen* (rotativ) am Entstehungs­ort
eliminiert. Die Kinematik-Bewegung selbst trägt nichts mehr zur
Drohnen-Anregung bei.

**Ebene 4 — Drohnen-Lageregelung**.
Was an Restgrößen übrig bleibt — Modellungenauigkeiten der Vorsteuerung,
nicht modellierte Stoßstörungen, Wind­einflüsse — wird durch die
klassische Lage- und Positionsregelung der Drohne kompensiert. Diese
Ebene wirkt langsam (15 Hz Lage, 2,5 Hz Position) und ist *nicht* als
primärer Kraft­bewältigungs­pfad konzipiert. Sie ist Backup.

## 7.3 Konfiguration der Endeffektor-Propeller (L3)

Aus der `[config.yaml]` und dem Drake-Modell:

| Parameter | Wert |
|---|---|
| Anzahl Propeller | 2 |
| Anordnung | Auf der RotX-Achswelle (1.4) |
| Drehrichtung | Gegenläufig (eliminiert Gyromoment) |
| Variabilität | Variabler Pitch / variabler Winkel zwischen Schubvektoren |
| Aktive Konfiguration in Drake | `fixed_pitch_2prop` (Phase 2 validiert) |
| PT1-Zeitkonstante | 50 ms (begrenzt durch Aerodynamik) |
| Resultierende Bandbreite | ~20 Hz (1/(2π × 50 ms)) |

⊳ **Auslegungsentscheidung:** Variabler Pitch wird gegenüber variabler
Drehzahl bevorzugt, weil die Pitch-Modulation deutlich schneller
ansprechen kann als die Drehzahl­änderung — letztere ist durch die
Rotorträgheit limitiert. Der Drehzahl-konstante Ansatz mit Pitch-Modulation
ist auch der Standard im Helikopter-Sektor (Cyclic-Pitch) und damit
technisch ausgereift. `[past chat]`

⚠ **Wichtig — Schubrichtung dreht mit RotX!** Bei einer RotX-Stellung
von z. B. 30° hat der Endeffektor-Schub eine *vertikale Komponente*.
Das ist im Drake-Modell berücksichtigt und muss in der Vorsteuerung
korrekt eingehen. `[claude.md Drake]`

## 7.4 Kraftbilanz am TCP (L3)

Im körperfesten Koordinatensystem der Drohne lautet die Bilanz am TCP:

$$
\mathbf{F}_D(t) = \mathbf{F}_\text{cut}(t) + \mathbf{T}_\text{aux}(t)
+ \mathbf{F}_\text{grav,aux} + \mathbf{F}_\text{inertia}(t)
$$

Ziel der Regelung: $\mathbf{T}_\text{aux}(t) = -\mathbf{F}_\text{cut}(t)$
für alle $t$. Damit wird $\mathbf{F}_D = \mathbf{F}_\text{grav,aux} +
\mathbf{F}_\text{inertia}$, also nur die *unvermeidbaren* Eigenanteile
der Hilfsrotor-Einheit. `[past chat HHC]`

## 7.5 Dreistufiger CAM-Feedforward (L3)

Der **eigentliche Game-Changer** gegenüber allen anderen Aerial-Manipulation-
Systemen ist die Tatsache, dass bei Bearbeitung **die CAM-Bahn vorab
bekannt** ist. Wir wissen also *bevor* der Fräser ins Material eintritt,
*wann* genau er eintauchen wird, und *welche Kraft* dort entstehen wird.
`[claude.md Drake]`

| Stufe | Latenz | Quelle | Wirkung |
|---|---|---|---|
| Stufe 1 — prädiktiv | 10–100 ms VOR Kontakt | CAM-Bahn + Ist-Pose | H-Propeller fährt vor, *bevor* Kraft kommt |
| Stufe 2 — reaktiv-schnell | ~1 ms | Spindelstrom-Beobachter | korrigiert Modellfehler |
| Stufe 3 — reaktiv-langsam | > 10 ms | Pose-Feedback | reglt Drift aus |

Stufe 1 *eliminiert* die Beobachter-Verzögerung — sie ist die Antwort
auf die schwierige Tatsache, dass beim Werkzeugeintritt die Kraft in
~0,1 ms von 0 auf Maximum springt und kein realer Beobachter dieser
Sprungantwort folgen kann. `[claude.md Drake]`

## 7.6 Inertial End-Effector Hold (L2)

Für Stoßstörungen (kurze äußere Impulse auf die Drohne, etwa Wind-Böen
oder transiente Reaktions­spitzen, gegen die auch der Massenausgleich
nicht vollständig wirkt) gibt es einen weiteren Reglerblock: den
**Task-Space Pose Hold**. `[reglererweiterung.md]`

Idee: Die Referenz ist die *konstante TCP-Pose im Weltframe*. Aus der
gemessenen Drohnenpose wird die nötige Gegenbewegung der Kinematik
berechnet:

$${}^D \mathbf{T}_{T,\text{soll}}(t) = \big({}^W \mathbf{T}_D(t)\big)^{-1} \cdot {}^W \mathbf{T}_{T,\text{ref}}$$

Diese Gegenbewegung wird *additiv* auf die nominalen Sollwerte des
bestehenden Reglers gegeben. Frequenztrennung:

- **schnell** — Kinematik / EE-Hold-Kompensation
- **langsam** — Drohnen-Rückführung zur Hover-Nominalpose

Diese Frequenztrennung verhindert, dass die Drohne mit dem Hold-Regler
*kämpft*. `[reglererweiterung.md]`

## 7.7 Patentkern (L4)

Schutzgegenstand wäre die **Mehrebenen-Kraftkompensations-Kaskade als
Architektur** für fliegende Bearbeitungs­plattformen — also nicht eine
Einzelmaßnahme, sondern die Kombination:

1. DC-Prozessauslegung als Ebene 1
2. Hilfsrotor-Einheit am Endeffektor mit Vorsteuerung als Ebene 2
3. Paarweise Massenausgleiche an den Bewegungsachsen als Ebene 3
4. CAM-prädiktiver Feedforward, der die Vorsteuerung *vor* dem
   Krafteintrag aktiviert
5. Drohnen-Lageregelung als Backup-Ebene

Es ist diese **Kaskade**, die das System überhaupt arbeitsfähig macht —
keine der Einzelmaßnahmen reicht allein. Die Stärke des Patents liegt
in der Kombination. `[neu]`

\newpage
# 8 Energiekette — Wireless Power Transfer (WPT)

## 8.1 Kernidee (L1)

Die Hauptdrohne wird **drahtlos mit elektrischer Leistung** versorgt:
ein bodengestützter Faserlaser (1064–1080 nm Yb-Faser) wird über eine
mehrachsige Pointing-Mechanik kontinuierlich auf einen
Receiver-Empfänger an der Drohne nachgeführt; ein **Laser Power
Converter (LPC)** wandelt die optische Leistung mit ~50 % Wirkungsgrad
in elektrischen Strom um, der über einen MPPT-DC/DC-Wandler in einen
gepufferten 100-V-DC-Bus eingespeist wird. `[past chat] [Recherche]
[Sprachnachr.]`

## 8.2 Topologie der Energiekette (L2)

```
   BODENSTATION (3)
   +-----------------------------------------+
   | Netzanschluss (3.4)                     |
   |    |                                    |
   |    v                                    |
   | Yb-Faserlaser (3.1)  1064–1080 nm       |
   |    |  η_WPE ≈ 40 %                      |
   |    v                                    |
   | Beam Expander (3.2)  10–20×             |
   |    |                                    |
   |    v                                    |
   | Pointing-Gimbal (3.3)                   |
   +-----|-----------------------------------+
         |
         | atmosphärischer Strahl
         | (1064 nm; η_atm ≈ 0,92 typ. Indoor/Halle)
         |
         v
   +----------------- HAUPTDROHNE (1) -------+
   | Receiver-Optik (5)  (Sammellinse,       |
   |    Apertur ⌀60 mm)                      |
   |    |  η_opt ≈ 0,95                      |
   |    v                                    |
   | LPC-Array (1.7)  Broadcom AFBR-POC506A6 |
   |    oder ISE-Custom                      |
   |    η_LPC ≈ 0,50–0,55 bei 1064 nm        |
   |    |                                    |
   |    v                                    |
   | DC/DC mit MPPT  η ≈ 0,95                |
   |    |                                    |
   |    v                                    |
   | Pufferakku / Supercap-Zwischenkreis     |
   |    (1.8)  500–1000 Wh als Transient-    |
   |    Buffer und Sicherheitsreserve        |
   |    |                                    |
   |    v                                    |
   |  100-V-DC-BUS  ============             |
   |    |        |          |       |        |
   |    v        v          v       v        |
   | BLDC/    Servomotor-  DC/DC   DC/DC    |
   | ESC      Treiber      24 V    5/3,3 V  |
   |    |        |          |       |        |
   | Haupt-   Kinematik   Avionik  Sensorik |
   | motoren  (1.1)        Computing         |
   | 8 ×      Druckkopf-                     |
   | Hover    Antrieb (1.6)                  |
   +-----------------------------------------+
```

`[Sprachnachr.] [past chat] [neu]`

## 8.3 Wellenlänge-Wahl 1064–1080 nm (L2)

⊳ **Auslegungsentscheidung:** Yb-Faserlaser bei 1064–1080 nm.
Begründung:

- Es ist die **breiteste industrielle Quellenbasis** weltweit. Geräte
  von 100 W bis 100 kW sind als Standardware verfügbar (IPG, Coherent,
  nLight, sowie chinesische Hersteller wie Raycus, MAX, MCWlaser).
  Chinesische 2-kW-Handschweißgeräte arbeiten bei
  1080 ± 10 nm. `[Recherche]`
- Es passt zu den **kommerziellen LPC-Chips** von Broadcom
  (AFBR-POC506A6, PT8-1070 nm, 55 % bei 18 W, 1000-h-Dauertest mit
  54,4 % Mittel — Datenblatt-Werte). `[Recherche]`
- Es passt zu den **deutschen Forschungspartnern**: Fraunhofer ISE
  (Dr. Helmers) hat für 1064 nm InGaAsP-Konverter im Programm, mit
  Spitzenwerten 53,6 % bei 1446 nm und 68,9 % bei 858 nm
  (GaAs/AlGaAs Rear-Heterojunction).
  `[Recherche]`
- Die **atmosphärische Transmission** bei 1064 nm in Hallenumgebung
  ist hoch (> 92 % über die relevanten 5–50 m).

## 8.4 LPC-Stand der Technik (L3)

| Hersteller / Quelle | Wellenlänge | Wirkungsgrad | Eigenschaften |
|---|---|---|---|
| **Broadcom AFBR-POC506A6** | 1064–1070 nm | **55 % bei 18 W** | InP-PT8 mit 8 InGaAsP-Subzellen, 10×10 mm, $V_\text{mpp} \approx 6$ V, $R_\text{mpp} \approx 2~\Omega$. **Kommerziell verfügbar.** Zertifiziert durch 1000-h-Dauerlauf (54,4 % Mittel) `[Photonics 2025, 12(5):406]` |
| **Fraunhofer ISE** (Helmers et al.) | 858 nm | **68,9 %** | GaAs/AlGaAs Rear-Heterojunction mit Photon Recycling — Forschungs-Höchstwert |
| Fraunhofer ISE / NRC / U Ottawa | 1446 nm | 53,6 % | InGaAsP, kürzlich publiziert (Cell Reports Physical Science 2025) |
| Fraunhofer ISE | 590 nm | 59 % | GaInP (Unterwasser-Anwendung, APL Photonics 2025) |
| AZUR Space, MH GoPower | div. | 30–50 % | weitere kommerzielle Quellen, geringerer Wirkungsgrad als Broadcom |

⊳ **Auslegungswert für WMAN: $\eta_\text{LPC} = 0{,}50$** — konservativ
und mit der kommerziell verfügbaren Broadcom-Zelle erreichbar.
Optimistischer 0,55 mit ISE-Custom-Chips wäre denkbar, ist aber kein
Auslegungsfundament.

## 8.5 Strategischer Kontakt — Fraunhofer ISE (L1)

⊕ **Wichtig für SPRIND:** Direkter Kontakt zu Dr. Henning Helmers
(Head of Department III-V Photovoltaics & Concentrator Technology,
Fraunhofer ISE Freiburg) besteht. Helmers leitet seit 2013 den
Bereich *Power-by-Light* am ISE — also exakt unsere Anwendung.
Telefonat hat stattgefunden (April 2026). Mögliche Rolle: assoziierter
Forschungspartner im SPRIND-Projekt mit Chip-Lieferung von
Custom-LPC-Designs. Das ist ein starkes Argument im Antrag und sollte
konkret in das Anhang-F-Team-Kapitel aufgenommen werden.
`[Sprachnachr.] [Recherche]`

## 8.6 Leistungsbilanz für 170 kg MTOW (L3)

✓ **Aktualisiert mit korrigierter Hover-Leistung** (DJI-FC100-Propeller­durchmesser
1,575 m statt zuvor falsch 0,71 m, siehe Kapitel 4.5 und 21).

| Position | Wert |
|---|---|
| Hover-Leistung elektrisch (Kapitel 4.5) | **31 kW** |
| Bearbeitungskinematik (Servomotoren, RMS) | 1,5 kW |
| Druckkopf elektrisch (Wire-DED, Material­abhängig) | 0,3–2 kW |
| Bordnetz (Avionik, Computing, Sensorik) | ~1 kW |
| Reserve / Akku-Nachladung | ~2 kW |
| **Gesamt am Drohnen-DC-Ausgang** | **~35 kW elektrisch** |
| LPC-Ausgang elektrisch (η_DCDC = 0,95) | ~37 kW |
| **Optisch am LPC-Eingang (η_LPC = 0,50)** | **~74 kW** |
| Bodenseitig vor Atmosphäre (η_atm × η_opt ≈ 0,87) | ~85 kW optisch |
| Wall-Plug-Anschlussleistung (η_WPE ≈ 0,40) | **~210 kW** |

✓ **Konsistenz mit dem 9-Gimbal-Demonstrator:** Die früher von Was
spezifizierte Auslegung **9 Gimbals × 4 Köpfe × 2 kW = 72 kW** optisch
Strahler-Ausgang trifft fast exakt diese Bilanz. Das ist kein Zufall —
die 9-Gimbal-Architektur war von Anfang an für die richtige Hover-Leistung
ausgelegt; die zwischenzeitliche Drake-Modellierung mit 0,71-m-Propellern
war daneben. `[neu, Konsistenzcheck]`

✗ **Korrigiert gegenüber früherer Version:** Vorherige Bilanz mit
70–100 kW Drohnen-DC und 400–575 kW Wallplug war auf Basis der falschen
67-kW-Hover-Leistung. Korrigierte Bilanz **35 kW Drohnen-DC und ~210 kW
Wallplug** ist erreichbar und konsistent mit Industriekomponenten.
`[Korrektur 2026-04-30]`

## 8.6a Anzahl Strahler-Einheiten (L2)

⊳ **Auslegungsentscheidung: 2-kW-China-Faserlaser als Strahler-Einheit.**
Begründung:

- **Kostengünstig pro Watt:** ~3.000–5.000 € pro Stück bei
  industrieller Qualität (Raycus, MAX, MCWlaser bei 1080 nm)
- **Massive Redundanz:** Bei ~38 Strahlern für die WMAN-Bilanz fällt
  ein einzelner Ausfall kaum ins Gewicht
- **Granularität:** Anzahl aktiver Strahler an aktuellen Bedarf anpassbar
- **Kompatibel zur 9-Gimbal-Architektur:** Mehrere Strahler pro Gimbal
  ergeben den 9 × 4 × 2 kW = 72 kW optisch Auslegungswert

| Größe | Wert |
|---|:---:|
| Optische Leistung am Strahler-Ausgang gesamt | ~85 kW |
| Optische Leistung pro 2-kW-Laser | 2 kW |
| **Anzahl 2-kW-Laser** | **~43** (mit 10 % Reserve, sonst 38) |
| Konfiguration mit 9-Gimbal-Architektur | 9 Gimbals × ~5 Köpfe = 45 Strahler |
| oder Alternative | 11 Gimbals × 4 Köpfe = 44 Strahler |

## 8.6b Receiver-Auslegung auf der Drohne (L2)

⊳ **Auslegungsentscheidung: 4 Receiver auf der Drohne**, einer pro
Drohnenarm (siehe Bild Draufsicht). Damit verteilt sich die optische Last
gleichmäßig und ist gegen einzelne Tracking-Ausfälle redundant.

| Größe | Wert pro Receiver | Gesamt (4 Receiver) |
|---|:---:|:---:|
| Optische Eingangsleistung | ~18,5 kW | 74 kW |
| LPC-Chips (Broadcom AFBR-POC506A6, 36 W/Chip) | ~514 | ~2.060 |
| Aktive LPC-Fläche pro Receiver (1 cm² je Chip) | ~514 cm² | ~2.060 cm² |
| Receiver-Durchmesser (rund) | ~256 mm | – |
| Bestromungsleistung pro Receiver elektr. | ~9,3 kW | ~37 kW |
| Strahler pro Receiver | ~10–11 | 43 |

⚠ **Kühlung:** Pro Receiver fallen ~9 kW Verlustwärme an (50 % der
optischen Eingangsleistung). Das erfordert aktive Kühlung — mit 1 m² hoher
Wärmeabfuhrleistung typisch handhabbar (Heatpipe + Lüfter, Wasserkühlung
optional). Detail in Konstruktionsphase. `[neu]`

## 8.6c Modulare Lastfolgeregelung — der "Energie-Knopfregler" (L2)

⊕ **Schlüsselvorteil der granularen 2-kW-Strahler-Architektur:** Die
gesamte Bodenstation kann an die *aktuelle Drohnenlast* angepasst werden,
statt permanent auf Vollast zu laufen. Mit ~43 Strahlern in 2-kW-Stufen
erhält das System einen **Energie-Knopfregler** mit 2-kW-Auflösung.

| Drohnen-Zustand | Aktive Strahler | Optisch [kW] | DC an Drohne [kW] |
|---|:---:|:---:|:---:|
| Stationärer Hover ohne Bearbeitung | ~25 | 50 | ~21 |
| Hover + leichte Bearbeitung | ~30 | 60 | ~25 |
| Hover + volle Bearbeitung (Standard) | ~37 | 74 | ~31 |
| Spitzenlast (Bahnbeschl. + DED voll) | ~43 | 86 | ~36 |

**Vorteile:**

- **Wallplug im Mittel ~150 kW** statt 210 kW Spitze — Stromkosten
  und Kühlungsbedarf reduzieren sich proportional
- **Lebensdauer­verlängerung** der Strahler durch Teilastbetrieb
  (Faktor 2–3 mehr Betriebs­stunden bei 60 % Last)
- **Ausfall einzelner Strahler** wird durch Reserveeinheiten unmittelbar
  kompensiert
- **Sanfter Hochlauf** möglich: System kann mit wenigen Strahlern starten
  und schrittweise hochfahren

→ Diese Architektur ist in **Patentfamilie 4** (Kapitel 11.5) als
Aspekt B "Modulare Lastfolgeregelung" geschützt.

→ Detaillierte Reserve-Aufschlüsselung der Hover-Leistung im Kapitel
21.11a.

## 8.7 Energie-Strategie — drei Optionen (L2)

⚠ **Strategische Auslegungsentscheidung — noch offen:**

**Option A — Volles WPT.**
~140–200 kW optisch dauerhaft auf der Drohne. Vollständige
WMAN-Vision realisiert. Bodenstation maximal aufwendig.

**Option B — Hybrid WPT + Akku.**
WPT versorgt den Hover-Mittelwert (~50 kW WPT optisch); ein größerer
Pufferakku auf der Drohne deckt Spitzen und Bearbeitungs­last ab. Akku
wird durch WPT zwischen Bearbeitungs­phasen nachgeladen. Bodenstation
kompakter, Drohne schwerer (Akku-Anteil größer). *Wahrscheinlich der
entspannteste Pfad für Phase 1.*

**Option C — Tethered + WPT-Backup.**
Elektrisches Kabel zum Boden für die Hauptenergie, WPT als Backup für
Bewegungsfreiheit. *Verletzt teilweise die WMAN-Vision* (kabellos),
ist aber für einen Hallendemonstrator pragmatisch und wird im
Antragsformular für Phase 3 explizit so vorgesehen
("zunächst kabelgebunden, dann WPT"). `[Antragsformular]`

⊳ **Vorschlag zur Diskussion (nicht final):**
Phase 1–2 nach Antragsformular bauen wir **kabelgebunden auf**
(Option C). Phase 3 ist die Migration zu WPT, vermutlich in
Hybrid-Form (Option B), weil das die Bodenstation pragmatisch hält und
trotzdem die *Kabellosigkeit* für die Demonstrator-Botschaft liefert.
Phase 4–5 zeigen vollwertiges WPT (Option A) als Demonstrator-Endbild.

## 8.8 Atmosphärische Sicherheits- und Effizienzbetrachtung (L2)

In einer typischen Werkhalle (kein Aerosol-belastetes Außenfeld) ist
die atmosphärische Transmission bei 1064 nm > 0,92 über 5–50 m
Reichweite. Im Außeneinsatz steigt die Variabilität durch
Wasserdampf, Aerosole und Schnee; das ist aber nur für die
Skalierungsstufen Brücke-im-Freien und später relevant.
`[Recherche]`

## 8.9 Patentkern WPT (L4)

Schutzgegenstand wäre das **verteilte Laser-Energieversorgungssystem
mit fail-safe Strahldivergenz**:

1. Mehrere parallele Laserquellen am Boden (Redundanz, höhere
   Gesamtleistung als von einer Einzelquelle möglich) `[past chat]`
2. Aktive Pointing-Gimbals pro Quelle, jeder folgt unabhängig dem
   Drohnen-Receiver
3. **Fail-safe Divergenz** als Kernsicherheitsmechanismus: solange das
   Tracking sauber auf das Receiver-Target zeigt, ist der Strahl
   kollimiert und energiedicht; sobald das Tracking abreißt, *divergiert
   der Strahl schnell* (Defokussierung), sodass die Leistungsdichte
   geometrisch unter das Risikoniveau fällt. Passive Sicherheit durch
   Strahlgeometrie statt durch aktiven Shutter. `[Sprachnachr.]`

\newpage
# 9 Versorgungsdrohne und Materialzufuhr (Bezugszeichen 2)

## 9.1 Kernidee (L1)

Die **Versorgungsdrohne (2)** ist ein kleinerer Quadcopter, der
seitlich außerhalb des Downwash der Hauptdrohne fliegt und über einen
**teleskopierbaren Materialrüssel (2.1)** Schweißdraht in den
Druckkopf der Hauptdrohne fördert. Die synchrone Drahtförderung
zwischen Versorgungs- und Hauptdrohne ist der Kern der mobilen
Materialnachversorgung. `[Sprachnachr.] [Bild Draufsicht]`

## 9.2 Geometrie und Anordnung (L2)

`[Bild Draufsicht] [Bild Seitenansicht]`

- Versorgungsdrohne fliegt **lateral** zur Hauptdrohne, *außerhalb* der
  Downwash-Säule der 8 Hauptmotoren — sonst würden die Strömungen
  beider Systeme miteinander interagieren und beide aus dem Gleichgewicht
  bringen
- Der **Rüssel (2.1)** ist *teleskopierbar* — Länge dynamisch an die
  Relativposition der beiden Drohnen anpassbar, sodass Bewegungen
  der Hauptdrohne nicht zu Spannungen am Anschlusspunkt führen
- Der Drahtdurchgang erfolgt **synchron**, d.h. die Drahtförderung
  in der Versorgungsdrohne ist mit der Drahtaufnahme im Druckkopf der
  Hauptdrohne mechanisch und regelungs­technisch gekoppelt
- Der **Anschluss am Druckkopf (1.6)** der Hauptdrohne erfolgt über
  einen flexiblen Übergang, der die letzte Bewegungs­toleranz aufnimmt

## 9.3 Massenüberlegung (L2)

⚠ **Zu klären (eigene Studie):** Konkrete Auslegung der
Versorgungsdrohne. Erste Plausibilisierung:

- Eine Drahtspule mit 1 mm Aluminium-Draht und 5 kg Material reicht
  für mehrere Stunden Bearbeitung (bei 0,2 kg/h Auftragsrate)
- Die Versorgungsdrohne selbst sollte **deutlich kleiner** sein als die
  Hauptdrohne, sonst dominiert ihre Komplexität die Demonstrator­logik
- Faustformel: ~25–35 kg MTOW für die Versorgungsdrohne reicht für
  Spule, Drahtfördermechanismus, Rüssel, eigene Energieversorgung
- Versorgungsdrohne hat *keine* Bearbeitungs­kinematik und keine
  Endeffektor-Propeller. Sie ist eine *normale* schwere Lastdrohne,
  technologisch deutlich weniger ambitioniert als die Hauptdrohne

## 9.4 Energieversorgung der Versorgungsdrohne (L2)

⊳ **Vorschlag (zu diskutieren):** Die Versorgungsdrohne hat *einen
eigenen kleinen Akku* mit etwa 30–60 Minuten Autonomie und kann auf
einer Bodenladestation regelmäßig nachgeladen werden. Sie *braucht*
kein eigenes WPT, weil:

- Ihre Leistungsklasse ist klein (~5–8 kW Hover für 25 kg MTOW)
- Eine zweite WPT-Strecke verdoppelt die Bodenstation-Komplexität
- Ein Akku-Wechsel-Konzept (Ladevorgang am Boden, Wechsel im Schnellverfahren)
  ist klassisch und einfach
- Die Versorgungsdrohne fliegt phasenweise (nur wenn neuer Draht gebraucht
  wird) — sie muss nicht über die gesamte Bearbeitungszeit autonom
  in der Luft bleiben

Eventuelle WPT-Versorgung der Versorgungs­drohne wäre eine optionale
Zukunfts­erweiterung, kein Phase-1-Element.

## 9.5 Patentkern Versorgungsdrohne (L4)

Schutzgegenstand:

1. **Versorgungsdrohne mit teleskopierbarem Materialrüssel** für die
   kontinuierliche Materialzufuhr zu einer fliegenden Bearbeitungsdrohne
2. **Synchronisierte Drahtförderung** zwischen Versorgungs- und
   Bearbeitungsdrohne, sodass Drahtspannungen kontrolliert bleiben
3. **Aerodynamische Anordnung** seitlich, außerhalb des Downwash der
   Bearbeitungsdrohne, mit kompensatorischer Pose-Regelung beider
   Systeme

`[Sprachnachr.] [neu]`

⊕ **Erweiterungspotential:** In einer späteren Stufe könnte das
gleiche Prinzip auch für *andere Materialien* genutzt werden — Pulver
für Pulver-LMD, Hilfsstoffe (Schutzgas-Kartuschen), Werkzeugwechsel-
Module. Die Versorgungsdrohne ist konzeptionell ein **mobiler Materialdepot**.

\newpage

# 10 Lasersicherheit und regulatorische Architektur

## 10.1 Kernidee (L1)

Bei optischen Leistungen im Bereich von 100 kW + ist Lasersicherheit
keine optionale Beigabe, sondern Architekturentscheidung. Der
WMAN-Sicherheitsansatz beruht auf **passiver Strahlgeometrie**: solange
das Tracking auf den Receiver zeigt, ist der Strahl kollimiert und
hochleistungsfähig; sobald das Tracking gestört ist, *divergiert der
Strahl unmittelbar*, sodass die Leistungsdichte unterhalb des
Risikoniveaus fällt. Passive Sicherheit dominiert, aktive Shutter sind
Backup. `[Sprachnachr.]`

## 10.2 Mehrstufige Sicherheitsarchitektur (L2)

⚠ **Zu detaillieren (eigene Sitzung):** Ein vollständiges
Sicherheits­konzept mit Verriegelungs­matrix, Klassifizierung und
Zertifizierungspfad. Die folgende Liste ist die Skizze:

1. **Geometrische Sicherheit (passiv):** Strahldefokussierung bei
   Tracking-Fehler. Die Defokussierung erfolgt **mechanisch** über die
   Optik (Beam Expander-Stellung), nicht über Software-Befehle, sodass
   sie auch bei Software-Ausfall greift.
2. **Tracking-Verlust-Detektion:** mehrere unabhängige Sensorpfade
   (Lasertracker auf den Receiver, Stereo-Kamera-Tracking, AprilTag-
   Verifikation). Mehrheits­entscheidung schaltet bei Verlust.
3. **Aktive Shutter (sekundär):** schnelle mechanische Shutter im
   Strahlweg an der Bodenstation als Backup.
4. **Geofencing:** definierter Sicherheitsraum um den Bearbeitungsort,
   außerhalb dessen die Laser nicht aktiviert werden dürfen.
5. **Zoneneinteilung der Halle:** Bediener-Bereiche und Strahl-Bereiche
   räumlich getrennt, mit Lichtschranken / Türverriegelungen.
6. **Klassifizierung:** Das System ist als ganzes Klasse-4 (im
   Strahlweg) — entsprechende Schutzbrillen, Beschilderung, geschulte
   Bediener, Notfallschalter.

## 10.3 Regulatorische Begleiter (L1)

⚠ **Zu klären:** Frühzeitiger Kontakt zu Beratern. Die folgenden
Akteure sind im Antragsformular bereits genannt: `[Antragsformular]`

- **LZH** (Laser-Zentrum Hannover) — Lasersicherheit, lokale Nähe
- **TÜV** — Anlagen­zertifizierung
- **MPA** (Materialprüfanstalt) — Bauteilzertifizierung
- **EASA / Luftfahrtbundesamt** — Drohnen-Flugzulassung

⊳ **Auslegungsentscheidung:** Berater werden *früh* an Bord geholt,
sodass Zertifizierungs­anforderungen bereits in die Konstruktion
einfließen, statt am Ende als Korrekturschleife aufzutreten.
`[Antragsformular]`

\newpage
# 11 Patentcluster

## 11.1 Strategischer Rahmen (L1)

WMAN ist kein Einzelpatent, sondern eine **Patent-Familie**. Strategie:
breite IP-Landschaft mit harten Kernpatenten. Die Kernpatente decken
die Mechanismen ab, die das *eigentlich Neue* am System sind; die
Beiwerk-Patente decken konkrete Realisierungs­details ab.

**Wichtige Korrektur gegenüber älteren Patentskizzen:** Der von
einer früheren KI-Sitzung vorgeschlagene Patent-Punkt
"frequenzbasierte Entkopplung" als eigenständige Familie ist
**redundant** — er ist ein Aspekt der Mehrebenen-Kraftkompensation
und der mehrstufigen Regelung, nicht ein eigener Erfindungs­kern.
`[neu, Korrektur]`

Ebenso ist "Prozessauslegung für fliegendes Fräsen" *nicht* ein
nachrangiges Beiwerk, sondern das mathematisch sauberste und am
breitesten verwertbare Patent — siehe DC-Resonanz-Theorem
(Kapitel 6). `[neu, Korrektur]`

## 11.2 Patentfamilie 1 — Mehrebenen-Kraftkompensations-Kaskade

⊳ **Kernpatent mit zwei Aspekten.**

**Aspekt A — Mehrebenen-Kraftkompensations-Architektur:**
Schutzgegenstand: Die *Architektur* aus DC-Prozess­auslegung
+ Endeffektor-Hilfsrotor + Massenausgleich der Achsen + CAM-prädiktivem
Feedforward + Drohnen-Backup-Regelung als Gesamtkomposition für
fliegende Bearbeitungsplattformen. Siehe Kapitel 7.

**Aspekt B — Differentieller Trägheits­kompensator:**

Schutzgegenstand: Aufteilung der Counter-Masse einer Linearachse einer
fliegenden Werkzeugmaschine in **zwei symmetrisch differentiell bewegte
Teilpakete** mit folgenden Merkmalen:

- **Mittel­wert-Kopplung** $s(q) = -q$ erfüllt den klassischen
  Newton-3-Schwerpunkt­ausgleich
- **Spreizungs­funktion** $d(q) = \sqrt{2(q_{\max}^2 - q^2)}$ kompensiert
  die Hauptträgheits-Variation; in Mittelstellung sind die Teilpakete
  maximal gespreizt, in Vollausschlag fahren sie zusammen
- Ergebnis: $\mathbf{I}(q) = \mathbf{I}_0 = \mathrm{const}$ über dem
  gesamten Verfahrbereich

**Mechanische Realisierungs­varianten als Unter­ansprüche:**

1. Zwei aktive Linearmotor-Antriebe pro Counter mit regelungs­technischer
   Synchronisation (Summen- und Differenz­kanal)
2. Summen-/Differential­getriebe mit zwei Antrieben (einer für $s$,
   einer für $d$)
3. Nichtlineare passive Kopplung über Kurvenscheibe oder elliptische
   Kulisse (Beziehung $d^2 + 2q^2 = d_0^2$)
4. Variable Spindelsteigung oder Seil-/Riemen­differential mit
   nicht­linearer Übersetzung
5. Aktive Regelung mit Online-Schätzung der Trägheits­variation und
   $d$-Sollwert­vorgabe

**Anwendungs­breite:** Nicht nur WMAN — der Trägheits­kompensator
adressiert ein **fundamentales Problem aller Werkzeug­maschinen mit
floating base** (Drohnen-Bearbeitung, Raumfahrt-Bearbeitung,
schwimmende Bearbeitungs­plattformen). Auch bei klassischen
Werkzeug­maschinen mit hoch­dynamischen Achsen relevant, wenn das
Maschinen­bett endliche Steifigkeit hat und Reaktions­momente die
Bauteilqualität beeinträchtigen.

**Bewusste Auslegungs­entscheidung WMAN:** Für WMAN Phase 1–3 wird
der Trägheits­kompensator **nicht** umgesetzt, weil die
Trägheits­tensor-Variation im Hover und in normalen
Bearbeitungs­geschwindigkeiten praktisch keine Stör­momente erzeugt
(siehe Kapitel 21.6b). Die Patent­anmeldung erfolgt trotzdem, um die
**Erfindung zu sichern** für:
- Hochpräzisions-Mikro­bearbeitung mit Sub-µm-Anforderungen (Phase 4-5)
- Lizenz­verwertung an Drittanwender (klassische Werkzeug­maschinen,
  Aerospace, Mikro­fertigung)
- Defensive Schutz­wirkung gegen Konkurrenz­anmeldungen

`[neu, Sitzung 30.04.2026 — Erfindung aus vertiefter Trägheits­tensor-Analyse]`

## 11.3 Patentfamilie 2 — DC-Resonanz-Prozessauslegung Fräsen

⊳ **Kernpatent.** Schutzgegenstand: Auslegungs­verfahren für
Helix-Schaftfräser unter der Helix-Lag-Bedingung
$\psi_\text{lag} = k \varphi_p$ mit Eingriffs­breite
$\varphi_\text{eng} \leq \psi_\text{lag}$, sodass die Schnittkraft
DC wird. **Auch ohne Drohne wertvoll** (Mikrobearbeitung, Präzisionsteile,
schwingungsempfindliche Werkstücke). Siehe Kapitel 6.

## 11.4 Patentfamilie 3 — Mehrstufige Regelungs­architektur

⊳ **Kernpatent.** Schutzgegenstand: Die kombinierte hierarchische
Regelung aus

- innerer schneller Achsservo-Schleife (4 kHz Encoder-Sampling,
  PT1-Servo, Beckhoff-EtherCAT-Standard)
- mittlerer Endeffektor-Pose-Regelung (Inertial End-Effector Hold im
  Task Space, ~50–100 Hz)
- äußerer langsamer Drohnenrückführung (15 Hz Lage, 2,5 Hz Position)
- prädiktivem CAM-Feedforward-Pfad

mit *expliziter Frequenztrennung* zur Vermeidung von Reglerkampf
zwischen den Schleifen. `[reglererweiterung.md] [config.yaml]`

## 11.5 Patentfamilie 4 — WPT mit fail-safe Strahldivergenz und modularer Lastfolgeregelung

⊳ **Kernpatent.** Schutzgegenstand mit zwei verbundenen Aspekten:

**Aspekt A — Fail-safe Strahldivergenz:** Mehrfachquellen-Laser-
Energie­übertragung mit aktivem Pointing-Tracking je Quelle und passiver
Strahldivergenz-Sicherheits­geometrie bei Tracking-Verlust. Siehe Kapitel 8.

**Aspekt B — Modulare Lastfolgeregelung:** **Aktive Anpassung der Anzahl
betriebener Strahler-Einheiten an die aktuelle Last der Empfänger­drohne**,
mit folgenden Merkmalen:

- Anzahl Strahler in 2-kW-Schritten dynamisch zu- und abschaltbar
- Lastregime-abhängige Aktivierung (stationärer Hover vs. Spitzenlast)
- Sanfter Hochlauf statt Volllast aus dem Stand
- Ausfall einzelner Strahler durch Reserve­einheiten kompensiert
- Lebensdauer­verlängerung durch Teil­last­betrieb

Diese **dynamische Lastfolgeregelung** unterscheidet WMAN grundlegend
von monolithischen WPT-Systemen mit einer einzelnen großen Quelle —
sie ist nur möglich durch die granulare Architektur aus vielen kleinen
Strahlern und ist damit ein eigenständiger Erfindungs­kern.

`[neu, Sitzung 30.04.2026]`

## 11.6 Patentfamilie 5 — Versorgungsdrohne mit teleskopierbarem Rüssel

Schutzgegenstand: Materialzufuhr zur Bearbeitungs­drohne durch eine
zweite Drohne mit teleskopierbarem Materialrüssel und synchronisierter
Drahtförderung, mit aerodynamischer Anordnung außerhalb des Downwash
der Bearbeitungs­drohne. Siehe Kapitel 9.

## 11.7 Patentfamilie 6 — Lasertracker-basiertes Kalibrierverfahren

Schutzgegenstand: Ein Verfahren zur Online-Kalibrierung der
kinematischen Parameter (DH-Parameter) der Bearbeitungs­kinematik
*während des Flugs*, basierend auf der externen TCP-Pose-Messung
durch einen Lasertracker und Rückrechnung zur Drohnenpose. Damit
werden Fertigungs­toleranzen, thermische Dehnungen und mechanisches
Spiel laufend ausgeglichen. `[claude.md Drake]`

## 11.8 Patentfamilie 7 — Mobile WMAN-Bodenstation

⊳ **Anwendungs-Kernpatent.** Schutzgegenstand: **Integration einer
Bearbeitungsdrohne, einer WPT-Strahler-Anlage und einer dieselelektrischen
Stromversorgung in einer mobilen Anhänger-Konfiguration**, mit folgenden
Merkmalen:

- Diesel-Generator (z.B. Hahn & Sohn HDE250RST3-Klasse) mit ausreichender
  Leistungsreserve für die Spitzenlast der WPT-Strahler
- Strahler-Array auf separat klappbarer Anhängerplattform mit
  Pointing-Mechanik
- Drohne klappbar im Pickup-Gepäckraum oder zweiten Anhänger transportabel
- Aufbauverfahren mit definierten Schritten für 30–60-Minuten-Aufbau
  vor Ort
- Kalibrierungs- und Inbetriebnahme-Routine mit minimalem Personalaufwand

Geschützt wäre:

1. die *Integration* der Komponenten zu einer einsatzfertigen mobilen
   Manufaktur
2. die *Kommissionierungs- und Aufbau­prozedur*
3. die *thermische und energetische Kopplung* zwischen Diesel-Generator,
   Strahler-Kühlung und Strahler-Versorgung (Abwärmenutzung möglich)
4. die *Sicherheitsarchitektur* für Outdoor-Einsatz (Augensicherheit,
   Geräuschemission, Brandschutz Diesel + Hochleistungslaser)

Diese Patentfamilie ist **strategisch wichtig** für die Erstanwendungen
DB-Netz-Weichen­reparatur, Brückenmonument­erhaltung und alle weiteren
in-situ-Anwendungen, weil sie die *anwendungs­fertige* WMAN-Konfiguration
schützt, nicht nur die einzelnen Technologie­bausteine.

`[neu, Sitzung 30.04.2026 — basiert auf User-Hinweis Hahn & Sohn HDE250RST3]`

## 11.9 Reihenfolge der Anmeldungen (L1)

⊳ **Vorschlag zur Diskussion mit Patentanwalt:**

1. **Familie 1 (Kraftkompensations-Kaskade)** — zuerst, weil die
   gesamte WMAN-Idee davon abhängt
2. **Familie 2 (DC-Theorem)** — parallel, weil eigenständig wertvoll
   und früher Schutzbedarf
3. **Familie 3 (Regelungs­architektur)** — kurz danach, weil sie
   fast ein Bestandteil von Familie 1 ist, aber technisch eigenständig
   bleibt (Software-Implementierung)
4. **Familie 4 (WPT-Sicherheit + Lastfolgeregelung)** — separat, weil
   andere Erfinder­gruppe möglich (ggf. zusammen mit Fraunhofer ISE,
   je nach Beitrag)
5. **Familie 7 (Mobile Bodenstation)** — wichtig, weil sie die
   Anwendungs­konfiguration schützt und Marktzugang absichert
6. **Familien 5 und 6** — später, weniger zeitkritisch

⚠ **Vor jeder Anmeldung:** Stand-der-Technik-Recherche durch
Patentanwalt. Nichts wird ohne professionelle Prüfung eingereicht.

\newpage
# 12 Arbeits- und Finanzierungsplan

## 12.1 Stand und Auftrag (L1)

⚠ **Wichtige Lücke:** Ein detaillierter Arbeitsplan mit Arbeitspaketen,
Stage-Gates, Risikoregister und Personalplanung pro Phase **liegt
derzeit nicht in einer konsolidierten Form vor**. Der vorhandene
Stand ist:

- **Antragsformular** enthält die 5 Phasen mit Dauer und Budget pro
  Phase (siehe unten).
- **Frühere Sitzungen** enthalten Bruchstücke (Personal­kostenrechnung
  für einen 4-Drohnen-Vorgängerdemonstrator, eine 5-stufige Roadmap
  über 96 Monate — beide nicht direkt übertragbar).
- **In ChatGPT oder eigenen Notizen** existiert möglicherweise ein
  detaillierterer Plan, der nicht in den Claude-Chats vorhanden ist.

Dieses Kapitel ist deshalb als **Skelett mit Slots** angelegt. Es
wird in einer eigenen Arbeitssitzung gefüllt, sobald der Plan
konsolidiert ist.

## 12.2 Phasenplan laut Antragsformular (L2)

Aus `[Antragsformular]` direkt übernommen:

| Phase | Dauer | Budget | Inhalt | Stage-Gate |
|---|---|---|---|---|
| 1 | 6 Mo | 500 k€ | Detaillierte Auskonstruktion und simulative Validierung des Komplettsystems. Erste KI-Module für Trajektorienplanung und adaptive Regelung. | System validiert, Bestellfreigabe erteilt |
| 2 | 9 Mo | 1.200 k€ | Paralleler Aufbau der Teilsysteme: Flugplattform, Präzisionskinematik, WPT-Prüfstand, Tracking. KI-Regler mit realen Messdaten trainiert. | Spezifikation erfüllt, Simulation und Messung konsistent |
| 3 | 7 Mo | 700 k€ | Integration zum Gesamtsystem, zunächst kabelgebunden, dann WPT. Erste Fräs- und Druckversuche. Digital Twin entsteht. | TCP-Präzision im Flug, erste Prozessversuche erfolgreich |
| 4 | 9 Mo | 1.000 k€ | Größere Strukturen unter Laborbedingungen. WPT-Vollleistung. Werkstoffprüfung nach EN-Norm. | Reproduzierbare Qualität nachgewiesen |
| 5 | 9 Mo | 850 k€ | Demonstrationsbrücke unter Laborbedingungen, Aufbau in Berlin. | Technologiereife öffentlich demonstriert |
| **Gesamt** | **40 Mo** | **4.250 k€** | | |

## 12.3 Aufzubauender Detailplan pro Phase (L2)

Pro Phase soll später ausgefüllt werden:

**Arbeitspakete (typisch 3–6 pro Phase):**
- AP-Nummer, Titel, Dauer, federführender Partner
- Ziele und Lieferobjekte
- Schnittstellen zu anderen APs
- Konkrete Personentage / FTE pro Monat

**Personalplanung:**
- Welche Rollen werden wann wie viel eingesetzt
- Eigenes Personal vs. externe Dienstleister
- Beraterrollen (LZH, TÜV, MPA, ISE-Fraunhofer)

**Hardwarebeschaffung:**
- Was wird wann beschafft
- Kostenschätzung pro Position
- Lieferanten / Alternativen

**Stage-Gate-Definition:**
- Messbare Erfolgskriterien (TCP-Genauigkeit, Schubreserve, übertragene
  Leistung etc.)
- Dokumenten­liefer­objekte (Reports, Test-Protokolle, Demo-Videos)
- Ausstiegsoptionen, falls Gate nicht erreicht

**Risikoregister pro Phase:**
- Identifizierte Risiken
- Wahrscheinlichkeit × Auswirkung
- Gegenmaßnahmen
- Wer ist verantwortlich

⚠ **Diese Tabellen müssen gemeinsam ausgefüllt werden.** Etwa 1–2
Arbeitssitzungen mit Was vorgesehen.

## 12.4 Konsistenzcheck zum Gesamtbudget (L1)

⚠ **Plausibilitätscheck noch ausstehend:** Sind 4.250 k€ realistisch
für 40 Monate? Eine grobe Schätzung:

- Personal (Hauptkostenträger, ~60 % nach SPRIND-Faustformel) → ~2.550 k€
- Hardware (Drohnen, Sensorik, Laser, Optik) → ~850 k€
- Beratung, Reisen, Patente, Dokumentation → ~425 k€
- Puffer (10 %) → ~425 k€

Bei einem 5-Personen-Team über 40 Monate (also ~16 Person-Jahre) und
Vollkostensätzen von 150–180 k€/Person-Jahr ergibt sich ein
Personalanteil von 2.400–2.880 k€ — passt grob zur Schätzung.

Konkretere Berechnung erst nach Detailplanung pro Phase möglich.

\newpage
# 13 Habilitation und wissenschaftliche Veröffentlichungen

## 13.1 Strategische Einbettung (L1)

Parallel zum SPRIND-Antrag verfolgt Was das Ziel einer **Habilitation**.
WMAN liefert dafür mehrere ineinandergreifende wissenschaftliche
Beiträge, die in einer Habilitationsschrift gebündelt werden können.

⊳ **Auslegungsentscheidung:** Habilitation und SPRIND-Projekt teilen
sich die *gleiche* technische Substanz, aber haben **unterschiedliche
Erkenntnisinteressen**:

- **SPRIND-Antrag:** "Können wir das System bauen und industriell
  einsetzen?" → Pragmatische, ehrliche Sprache.
- **Habilitation:** "Welche generalisierbaren wissenschaftlichen Erkenntnisse
  fallen aus diesem System ab?" → Mathematisch saubere, theoriebezogene
  Sprache.

Beide ziehen ihre Inhalte aus dieser Wissensdatei.

## 13.2 Wissenschaftliche Beiträge — Kandidatenliste (L1)

In zunehmender Reife / Reihenfolge der Veröffentlichung:

1. **DC-Resonanz-Theorem** (Kapitel 6).
   Mathematisch fertig, numerisch verifiziert. Erste Veröffentlichung
   möglich noch in 2026. Zielzeitschrift: *CIRP Annals*, *International
   Journal of Machine Tools and Manufacture*.

2. **Mehrebenen-Kraftkompensations-Kaskade** (Kapitel 7).
   Modell + Simulation + Messung am Demonstrator. Veröffentlichung
   wahrscheinlich nach Phase 2/3. Zielzeitschrift: *Mechatronics*,
   *Control Engineering Practice*.

3. **Inertial End-Effector Hold im Task Space**
   (`reglererweiterung.md`). Detaillierte Reglerstruktur mit
   Beweis der Stabilität für die spezifische Hierarchie.
   Zielzeitschrift: *IEEE Transactions on Robotics*, *Automatica*.

4. **WPT-Energieübertragung mit fail-safe Strahldivergenz**
   (Kapitel 8). Eher applikationsorientiert, ggf. zusammen mit
   Fraunhofer ISE als Co-Autoren. Zielzeitschrift: *Optics Express*,
   *Applied Optics*.

5. **Aerial-Manufacturing-Konzeptarbeit** (Übersichtsartikel).
   Gegen Ende der Habilitation als integratives Werk. Zielzeitschrift:
   *Nature Machine Intelligence* (oder vergleichbar in Robotik).

⚠ **Zu klären:** Welcher Habilitations­ausschuss / welche Universität.
Das ist eine grundsätzlich andere Frage als der SPRIND-Antrag und
sollte nicht zeitlich verzahnt sein. Empfehlung: Habilitation als
*paralleles* Projekt anlegen, nicht als Vorbedingung für SPRIND.

## 13.3 Habilitations-Schriftform (L1)

Eine *kumulative Habilitation* aus 4–6 Erstautoren­publikationen plus
Synthese-Einleitung wäre die zeit­ökonomische Form. Eine *Monographie*
ist möglich, aber zeitaufwendiger und gerade in der Robotik unüblich
geworden. `[past chat]`

## 13.4 Hinweise von früheren Sitzungen (L1)

Aus Diskussionen zur Habilitation: `[past chat]`

- Den Demonstrator nicht als monolithisches "Drucken+Fräsen+Vermessen+
  WPT+Versorgung in einem Schritt" zeigen, sondern *gezielt einzelne
  Aussagen isolieren*. Jede Publikation hat eine klare Falsifikations­hypothese.
- Habilitation kann mit der bestehenden Picum-Kompetenz (mobile Bodenrobotik)
  als *fachlicher Hintergrund* arbeiten, soll aber das WMAN-Material als
  *neue eigenständige Forschungsleistung* präsentieren.

\newpage

# 14 Risikoregister

## 14.1 Methodik (L1)

Ein vollständiges Risikoregister ist **noch zu erstellen** — vermutlich
in einer eigenen Arbeitssitzung. Pro Risiko sollen erfasst werden:

- Beschreibung
- Wahrscheinlichkeit (1–5)
- Auswirkung (1–5)
- Score (W × A)
- Phase, in der das Risiko zuerst auftritt
- Gegenmaßnahmen (präventiv und korrektiv)
- Verantwortlicher

## 14.2 Identifizierte Risikofelder (L2)

Aus den vorliegenden Materialien lassen sich folgende Risikofelder
sammeln, die in das Register eingehen sollten:

**Technisch-physikalisch:**
- Regeneratives Rattern (Chatter) — Stabilitäts­karte zwingend.
  `[claude.md Drake]`
- Strukturelle Eigenfrequenzen der Drohnen­arme (~8–15 Hz, im
  Lageregelungs-Bandbereich!).
- Aerodynamische Kopplung Versorgungsdrohne ↔ Hauptdrohne
- Spanabfuhr durch Propeller-Downwash (Aluminium-Aufbauschneidenbildung).
  `[claude.md Drake]`
- Singularitäten der 5-Achs-Kinematik bei RotX/RotY nahe ±90°.
  `[claude.md Drake]`
- LPC-Wirkungsgrad-Drift bei Temperatur, Verschmutzung, Verschleiß.
- Atmosphärische Trübung im Außeneinsatz.

**Regelungstechnisch:**
- Servo↔Drohne Kopplung erzeugt Instabilitätsrisiko (Newton 3).
  `[claude.md Drake]`
- Sensorrauschen + Latenz bei Sensor­fusion.
- Reglerkampf bei nicht­abgestimmten Schleifen­bandbreiten.

**System / Integration:**
- Unbekannte-Unbekannte aus erstem Aufbau (Kabel, Lieferanten,
  Schnittstellen). `[Antragsformular]`
- Software­komplexität bei drei parallelen Reglerpfaden.

**Sicherheit / Regulatorik:**
- Drohnen-Flugzulassung (170 kg ist eine andere Liga als 25-kg-UAV).
  `[claude.md Drake DR-1]`
- Lasersicherheit Klasse 4 mit Personen in der Nähe.
- Bauteilzertifizierung der Brückenmonument-Struktur.

**Wirtschaftlich:**
- Personal­verfügbarkeit (Spezialisten Drohne+Werkzeugmaschine sind selten).
- Zeitliche Verzögerungen Lieferanten (Beckhoff, IPG, Broadcom/ISE-LPC).
- Kostenüber­schreitung bei Hardware-Iterationen.

**Strategisch:**
- Konkurrenz durch andere Aerial-Manufacturing-Gruppen (Kovač/Imperial,
  Nikolakopoulos/Luleå, ETH Zürich).
- Patentanmeldungen anderer Akteure vor unseren.
- Marktakzeptanz erste Anwendung (DB Netz: noch im Gesprächs­stadium).

⚠ **Auszufüllen:** Wahrscheinlichkeit × Auswirkung × Gegenmaßnahmen pro
Position.

\newpage
# 15 Wettbewerb und Stand der Technik

## 15.1 Direkte Vergleichsgruppen (L1)

Die direkteste Vergleichsgruppe sind Forschungs­teams, die an frei
fliegender Fertigung arbeiten:

- **Mirko Kovač** (Imperial College London / Empa-Konsortium mit UCL,
  Bath, Penn, Queen Mary, TUM, später EPFL). Aerial-AM mit Kunststoff
  und Zement­schaum aus dem Flug. *Ähnlichkeit:* Grundidee fliegender
  Fertigung. *Unterschied:* leichte Materialien, geringe Kräfte,
  Millimeter­genauigkeit — gegenüber unserer Metallpräzision. Nature
  2022, Science Robotics 2025 (das Framework, das selbst Energie­versorgung,
  Nutzlast und Präzision als ungelöste Hürden benennt).
  `[Antragsformular]`

- **George Nikolakopoulos** (Luleå University). Aerial 3D printing in
  Schaum, chunk-basierte Multi-UAV-Koordination. Ähnliches Forschungs­feld,
  ähnlich leichte Materialien.

- **Carnegie Mellon LLM-Drone**. Drohnen platzieren magnetische
  Bausteine. Diskreter Ansatz, wenig Übertragbar­keit auf Metall.

- **ETH Zürich**. Flugroboter mit Saugnapf-Andocken, Kräfte bis 150 N.
  *Wesentlicher Unterschied:* mechanisches Andocken — aus Picum-Sicht
  konstruktiv aufwendig, einschränkend in Bauteilgeometrie und
  Zugänglichkeit. Freies Schweben ist die schwierigere, aber richtige
  Lösung.

⊳ **Positionierungs-Kernsatz:** *Uns ist kein Unternehmen und keine
Forschungsgruppe bekannt, die frei fliegende Metallfertigung mit
industrieller Präzision systematisch verfolgt. Genau hier positioniert
sich WMAN.* `[Antragsformular]`

## 15.2 Indirekte Vergleichsgruppen (L1)

- **WPT-Systeme für Drohnen.** LaserMotive (Stalker UAV, 48 h Flugzeit,
  400 W über 1 km), US Naval Research Lab (1,6 kW über 1 km, 2022),
  PowerLight + DARPA POWER (kW-Klasse über 1,5 km, 2024–2025), DARPA
  POWER PRAD (800 W über 8,6 km, 2025). Alle versorgen Standard-Drohnen
  mit Standard-Mission, nicht eine Werkzeug­maschine im Flug.
  `[Recherche]`

- **Industrielle WPT-Forschung.** Fraunhofer ISE (Helmers et al.) als
  einer der weltweit führenden Akteure für LPC-Chip-Entwicklung. Direkter
  Kontakt vorhanden — möglicher SPRIND-Partner. `[Recherche]`

- **Aerial Manipulation generell.** Im DLR und an der ETH Zürich gibt
  es einen breiten Forschungsstrang zu Drohnen­manipulatoren. Diese
  arbeiten typisch mit Kräften unter 10 N und ohne Bearbeitungs­anspruch.

## 15.3 Drei Killersätze für Diskussionen mit Skeptikern (L1)

Zur internen Verwendung — wenn Experten in Diskussionen mit
Detaildebatten antreten: `[past chat]`

1. *"Gibt es ein Naturgesetz, das dagegen spricht? Nein? Dann ist es
   eine Frage von Budget, Zeit und Ingenieurarbeit."*

2. *"Beim mobilen Fräsroboter habe ich dasselbe gehört. Der ist heute
   bei TRL 9. Ich kenne diesen Film."*

3. *"Genau das ist Teil der Forschung. Wenn es schon gelöst wäre,
   bräuchten wir das Projekt nicht."*

Aus den 50 in einer früheren Sitzung gesammelten Experten­einwänden
zitiert *keiner ein Naturgesetz*. Alle 50 sind Engineering-,
Kosten-, Regulatorik- oder Vorstellungs­kraft-Einwände — und damit
durch Engineering, Geld, Regulatorik oder Zeit lösbar. `[past chat]`

\newpage

# 16 Erste Märkte und Anwendungen

## 16.1 Strategische Linie (L1)

Die Vision ist breit (siehe Kapitel 1.4 Skalierungslinie), aber für
SPRIND und Patente ist es entscheidend, die *erste* Anwendung sehr
konkret zu benennen — eine, an der man Entwicklungs­fortschritt
messen kann.

⊳ **Vorschlag erste Anwendung:** **In-situ-Reparatur und Aufarbeitung
von Bahnweichen** (DB Netz). Begründung:

- DB Netz hat 70.000 Weichen mit dokumentiertem Sanierungsstau.
  `[past chat]`
- Bundeseigene Infrastruktur — politisch maximal exponiert.
- Picum hat bereits **bestehende Gespräche** mit DB Netz.
  `[past chat]`
- Mobile Vor-Ort-Aufarbeitung passt perfekt zur WMAN-Idee.
- Das politische Großbudget ("500-Mrd-Sondervermögen Schiene") gibt
  Rückenwind.

## 16.2 Mittelfristige Anwendungen (L1)

- **Aerospace-Strukturreparatur** — Großbauteile in der Halle
- **Großbauteilfinishing** — Gussteile, Schweißkonstruktionen
- **AM-Nachbearbeitung** — Druckteile mit Stützstrukturen, die
  bodengebunden schwer erreichbar sind
- **Brücken- und Großstruktur­reparatur** — Bestand vor Ort

## 16.3 Langfristige Anwendungen (L1)

- **Offshore** (Windkraft, Plattformen)
- **Raumfahrt** (Orbital­fertigung, ISS-Außenarbeiten)
- **Mond / Mars** (in-situ Resource Utilization)

\newpage
# 17 Team und Kompetenzen

## 17.1 Stand und Auftrag (L1)

⚠ **Lücke:** Detaillierte Team-Aufstellung mit Lebensläufen,
Kompetenzbeschreibungen und Rollen­verteilungen ist **noch zu erarbeiten**.
Der Antragsformular-Text liefert die Eckdaten:

> *"Wir sind ein eingespieltes interdisziplinäres Team aus
> Wissenschaftlern, Ingenieuren und Praktikern mit Kompetenzen in
> Präzisions-Werkzeugmaschinenbau, Robotik, Regelungstechnik,
> Werkstoffkunde, Schwingungsdynamik und Softwarearchitektur."*
> `[Antragsformular]`

## 17.2 Tragende Personen (L1)

- **Was** — Founder, Geschäftsführer Picum, Dr.-Ing. Antragsteller WMAN
  - Doktorat in Werkzeugmaschinenbau / Mobile Robotik
  - 9 Jahre Picum, Aufbau zweier TRL-9-Systeme (BART und LISA)
  - WMAN-Konzeption, Patente, mathematische Grundlagen
  - Strategischer Lead, Forschung

⚠ **Zu ergänzen:** Co-Geschäftsführer Picum (operativer Lead Picum-
Bestandsgeschäft, sodass Was sich auf WMAN konzentrieren kann), das
WMAN-Engineering-Team, externe Berater.

## 17.3 Externe Berater (L1)

Aus `[Antragsformular]`:
- **LZH** (Laser-Zentrum Hannover) — Lasersicherheit
- **TÜV** — Anlagen­zertifizierung
- **MPA** — Bauteilzertifizierung
- ⊳ **Vorschlag:** Fraunhofer ISE (Dr. Helmers) — assoziierter
  Forschungspartner für LPC-Technologie

## 17.4 Kapazitäten, die noch fehlen (L1)

Aus `[Antragsformular]`:

> *"Wir benötigen Berater-Kapazitäten in drahtloser Leistungselektronik,
> optischer Auslegung sowie Sicherheit und Zertifizierung."*

⚠ **Zu klären:** Konkrete Personen / Institutionen für diese drei Bereiche.

\newpage

# 18 SPRIND-spezifische Argumentation

## 18.1 Warum gerade SPRIND? (L1)

Aus `[Antragsformular]`:

WMAN ist eine **capability-first-Innovation**: Mehrere offene
Kernfragen müssen *gleichzeitig* gelöst werden, um das Gesamtsystem
nutzbar zu machen. Schon ihre Beantwortung kann erste Märkte und
Spin-offs eröffnen.

- **Klassisches VC** scheidet aus, weil der breite Markteintritt für
  klassische Investoren zu weit in der Zukunft liegt und technologisch
  zu riskant ist.
- **Banken** scheiden aus wegen fehlender Besicherbar­keit.
- **Standardprogramme** (ZIM, KMU-innovativ, EU-Forschung) sind für
  einzelne Teilbausteine sinnvoll, aber für das Gesamt­vorhaben zu
  fragmentiert oder logisch nicht passend.
- **Eigenmittel­anforderungen und Vorfinanzierungs­pflichten** anderer
  Programme sind erheblich.

→ WMAN liegt **genau in der Lücke** zwischen industriell bewiesener Basis
und einer noch nicht klassisch finanzierbaren Sprung­innovation. Genau
diese Lücke ist die Daseins­berechtigung von SPRIND.

## 18.2 Was SPRIND außer Geld noch leisten kann (L1)

Aus `[Antragsformular]`:

1. **Regulatorische Türen öffnen** — Flugzulassung (EASA, LBA),
   Lasersicherheit (BG / DGUV / TÜV), Bauteilzertifizierung
2. **Kooperationen anbahnen** — Raumfahrt (ESA, DLR), Fraunhofer-Institute,
   Erstanwender wie DB Netz
3. **Sparring im Tech-Team** — Austausch mit anderen SPRIND-Projekten
4. **Öffentlichkeits­arbeit** — Reichweite öffnet Türen zu Medien, Politik,
   Talenten
5. **Signal-Effekt** — Anschluss­finanzierung privat wird leichter

## 18.3 Strukturelle Trennung (L1)

⊳ **Wichtig:** WMAN wird als **eigene Rechtseinheit** geführt, nicht
in Picum integriert. Lizenz­rechte zur bestehenden Picum für die
mobile Bodenkomponente sind vertraglich geregelt. Das vermeidet den
Verdacht, SPRIND-Mittel würden zur Quersubventionierung des bestehenden
Picum-Geschäfts genutzt. `[past chat]`

\newpage

# 19 Offene Fragen und nächste Schritte

## 19.1 Offene Auslegungsentscheidungen ⊳

- **Energie-Strategie** (Kapitel 8.7): Volles WPT vs. Hybrid vs.
  Tethered → Vorschlag im Skelett liegt vor, finale Entscheidung
  in eigener Sitzung.
- **Versorgungsdrohne — Energie­versorgung** (Kapitel 9.4): Akku
  mit Bodenladung vs. eigenes WPT.
- **Demonstrator vs. Brücken­monument**: ist der Demonstrator-Pfad
  in den Phasen 1–4 voll konsistent zum Brücken­monument-Endbild,
  oder gibt es Skalierungs­sprünge?

## 19.2 Offene Verifikationen ⚠

- **Drake-config-Update auf 4 kHz** Controller-Rate (Phase-2+ in
  `[claude.md Drake]` beschlossen, in `[config.yaml]` noch 2 kHz).
- **Konkrete konstruktive Auslegung der Schwungmassen** (Material,
  Lagerung, Antrieb) — aktuell nur Modellgrößen.
- **Konkrete ESC-Wahl** für 670 A Hover-Strom bei 100 V Bus.
- **Konkrete Auslegung der Versorgungs­drohne** (MTOW, Akku, Rüssel-
  Kinematik).
- **LPC-Array-Konfiguration** (wie viele Chips, parallel/seriell, MPP-
  Verschaltung, Kühlung).

## 19.3 Offene technische Detaillierungen ⊕

- **Lasersicherheits­architektur** — Verriegelungs­matrix, Klassifizierung,
  Zertifizierungspfad.
- **Risikoregister** — vollständig befüllen.
- **Detail-Arbeitsplan pro Phase** — APs, Personentage, Hardware,
  Stage-Gates.
- **Mathematische Anhänge** — Massenausgleich-Auslegung formal
  herleiten, Inertial-Hold-Reglerstabilität nachweisen.

## 19.4 Vorschlag für die nächsten Sitzungen (L1)

Reihenfolge nach Priorität für die SPRIND-Antragsreife:

1. **Elektrische Energiekette finalisieren** (Auslegungsoptionen
   entscheiden, LPC-Zahlen schärfen, Pufferkonzept festlegen)
2. **Massenauslegung der Impulskompensation mathematisch herleiten**
   (eigene Sitzung, fließt in mathematische Anhänge ein)
3. **Detail-Arbeitsplan pro Phase erstellen** (mit Stage-Gates, APs,
   Personalplanung)
4. **Risikoregister vollständig befüllen**
5. **Patentcluster mit Patentanwalt schärfen** (vor Anmeldungen
   Stand-der-Technik-Recherche)
6. **Lasersicherheits­architektur ausarbeiten**

\newpage

# 20 Quellenverzeichnis

## 20.1 Eigene Dokumente

- `wman_resonance_theorem.md` — DC-Resonanz-Theorem mit Beweis,
  Verifikation, sechs Abbildungen. Sitzung April 2026.
- `claude.md` (9-Gimbal-Demonstrator) — Aufgeladen 28.04.2026.
- `claude.md` (Drake-Simulationsprojekt Bearbeitungsdrohne) —
  Aufgeladen 28.04.2026, Stand 14.04.2026.
- `config.yaml` (Drake-Simulationsprojekt) — Aufgeladen 28.04.2026,
  Version 2.0 vom 14.04.2026.
- `VALIDATION.md` (Drake-Simulationsprojekt) — Aufgeladen 28.04.2026.
- `reglererweiterung.md` (Inertial-Hold-Regler) — Aufgeladen 28.04.2026.
- Arbeitsversion SPRIND-Antragsformular (`Arbeitsversion_Antragsformular.docx`)
  — Aufgeladen 28.04.2026.
- Renderings: `Gesamtsystem_Draufsicht.png`, `Gesamtsystem_Seitenansicht.png`,
  `Berlin_Monument.png` — Aufgeladen 28.04.2026.

## 20.2 Externe Publikationen (Auswahl)

LPC und WPT:

- *Photonics* 2025, 12(5), 406. doi:10.3390/photonics12050406.
  "55% Efficient High-Power Multijunction Photovoltaic Laser Power
  Converters for 1070 nm" — Broadcom AFBR-POC506A6.
- *Cell Reports Physical Science* 2025. "Multi-junction laser power
  converters exceeding 50 % efficiency in the short wavelength infrared"
  — Helmers, Hinzer et al., 53,6 % bei 1446 nm.
- *APL Photonics* 2025, 10(4):041304. "Rear-heterojunction GaInP laser
  power converter with 59 % monochromatic efficiency at 590 nm"
  — Helmers et al.
- *Physica Status Solidi RRL*. "68.9 % Efficient GaAs-Based Photonic
  Power Conversion Enabled by Photon Recycling and Optical Resonance"
  — Helmers et al.

Aerial Manufacturing:

- *Nature* 2022. "Aerial additive manufacturing with multiple
  autonomous robots" — Mirko Kovač et al.
- *Science Robotics* 2025. Aerial-AM-Framework — Kovač et al.

DC-Resonanz / Schnittkraftmodell:

- Altintas, Y. *Manufacturing Automation*. Cambridge University Press.

⚠ **Vollständige Quellenliste mit DOIs ist beim ersten Anhang-Schreiben
sauber zu kuratieren.** Die obige Liste enthält nur die explizit
referenzierten Quellen.

\newpage

# 21 Auslegungskette — kanonische kausale Ableitung

## 21.1 Zweck dieses Kapitels (L1)

Dieses Kapitel ist die **Single Source of Truth** für alle Auslegungsgrößen
des WMAN-Systems. Es leitet von wenigen freien Eingabe­parametern
(Werkstoff, Werkzeug, Schnittparameter) systematisch *von innen nach
außen* alle abgeleiteten Größen ab — von der Spindelmasse bis zur
Anschlussleistung der Bodenstation. Jeder Wert in den anderen Kapiteln
des Dokuments muss mit den hier abgeleiteten Werten konsistent sein.
`[neu, Sitzung 30.04.2026]`

**Aufbau:** Vom Werkzeug (innerste Komponente) über die Bearbeitungs­kinematik,
Drohne und WPT-Strecke bis zur Bodenstation und Steuerungs­hardware. Pro
Stufe wird die Größe sauber begründet und mit der vorhergehenden Stufe
verkoppelt. Iterations­schleifen (z.B. Akku-Masse → MTOW → Hover-Leistung
→ Akku-Größe) werden explizit gemacht.

**Verwendung:** Aus diesem Kapitel ist das später folgende **Berechnungs­tool**
direkt eine *Implementierung* — Backend in Python mit Streamlit-Frontend, das
alle Stufen ausführt und Ergebnisse als Sankey-Diagramm und Tabellen liefert.

## 21.2 Stufe A — Prozesseingaben (User Inputs) (L2)

Die *einzigen frei wählbaren* Größen sind die Prozessparameter:

| Eingabe | Symbol | Standardwert WMAN | Einheit |
|---|:---:|:---:|:---:|
| Werkstoff | – | AlSi10Mg (HSM Aluminium) | – |
| Werkzeugdurchmesser | $D$ | 10 | mm |
| Zähnezahl | $z$ | 6 | – |
| Helixwinkel | $\beta$ | 50 | ° |
| Axiale Schnitttiefe | $a_p$ | 4,4 | mm |
| Radiale Schnitttiefe (Eingriff) | $a_e$ | 0,205 | mm |
| Vorschub pro Zahn | $f_z$ | 0,010 | mm |
| Schnittgeschwindigkeit | $v_c$ | 700 | m/min |
| Bearbeitungsmodus | – | Fräsen / Wire-DED | – |

`[DC-Theorem-Verifikationsfall]`

## 21.3 Stufe B — Prozessgrößen (DC-Theorem-Block) (L3)

Aus den Prozesseingaben werden mit dem Altintas-Modell und dem
DC-Theorem (Kapitel 6) die Bearbeitungs­kraftgrößen abgeleitet:

| Größe | Formel | Wert (Standardfall) |
|---|---|:---:|
| Drehzahl | $n = v_c / (\pi D)$ | 22.282 1/min |
| Zahn-Eingriffsfrequenz | $f_t = z \cdot n / 60$ | 2.228 Hz |
| Helix-Lag-Winkel | $\psi_\text{lag} = a_p \tan\beta / R$ | 1,049 rad |
| Pitch-Winkel | $\varphi_p = 2\pi/z$ | 1,047 rad |
| **DC-Bedingung** | $\psi_\text{lag} = k \varphi_p$ | $k=1$ ✓ |
| Mittlere Schnittkraft | aus Altintas-Integration | 26,7 N |
| Erste Harmonische (Ripple) | aus Altintas-Spektrum | 0,15 N (0,56 %) |
| Spindelleistung | $P = M_\text{cut} \cdot \omega$ | ~2,5 kW |

→ **Resultat:** Schnittkraft ist **DC** (keine Anregung der Drohne im
Frequenzbereich der Bearbeitung). Bahn­anregungen entstehen ausschließlich
aus Achsbewegungen (Stufe C).

## 21.4 Stufe C — Bewegungsanforderungen Kinematik (L2)

| Anforderung | Wert | Begründung |
|---|:---:|---|
| Achs-Maximalbeschleunigung | **1 g = 9,81 m/s²** | ausreichend für HSM mit HSK25E-Werkzeugen |
| Achs-Maximalgeschwindigkeit | 1–5 m/s | je nach Bahn |
| Verfahrweg pro Achse | ±250 mm | aus konstruktiver Auslegung |
| Schwenkdynamik B/C | 20 rad/s² | Standard 5-Achs HSM |

⊳ **Auslegungsentscheidung 1 g:** Bei größeren Werten würde die X-Achsen-
Antriebskraft auf > 4.500 N steigen — was Industrie-Linearmotoren der
größten Klasse erfordert. Bei HSM mit HSK25E-Werkzeugen (kleine Werkzeuge,
kurze Eingriffe) ist 1 g praktisch ausreichend. Bei Bedarf ist die
Kette parametrisch nach oben skalierbar.

## 21.5 Stufe D — Komponentenmassen (Bottom-up) (L3)

Begründungen pro Komponente:

| Komponente | Wert [kg] | Begründung |
|---|:---:|---|
| Werkzeug + HSK25E-Halter | **0,3** | Kleine Werkzeuge, HSK25E-Standard für Mikrobearbeitung |
| Spindel | **2,5** | Klasse SycoTec 4064 oder Fischer MFW-650, ~3 kW elektrisch |
| B-Achse (Dreh um Y) | **2,0** | Hohlwellen-Direktantrieb, in Spindelhalterung integrierbar |
| C-Achse (Dreh um Z) | **2,0** | Direktantrieb mit Schwenklagerung |
| Z-Wagen + Z-Schiene + Linearmotor | **2,0** | Klasse Beckhoff AL8050, kompakt |
| Y-Wagen + Y-Schiene + Linearmotor | **3,0** | Klasse Beckhoff AL8060, etwas kräftiger |
| X-Wagen + X-Schiene + Linearmotor | **5,0** | Klasse Beckhoff AL8090, robuster |
| Strukturträger (CFK, fest) | **7,6** | Anbindung Drohne ↔ Kinematik, Kabel-/Sensorführung |
| **Strukturmassen Summe** | **24,4** | |

⚠ **Konstruktive Herausforderung:** Die "2 kg pro Linearwagen" sind
ehrgeizig — Beckhoff AL8050 wiegt allein ~2,5 kg ohne Schiene und
Encoder. Die Werte sind als **Auslegungsziel mit konstruktiven
Sondermaßnahmen** zu verstehen. Realistische Beckhoff-Standardlösungen
würden etwa 4–14 kg pro Achse bedeuten — siehe Sensitivitätstabelle in
21.10.

## 21.6 Stufe E — Massenausgleich (Counter-Massen) (L3)

**Bedingungen:**

A. Newton-3-Eliminierung pro Achse: $m_w \cdot a + m_c \cdot a_c = 0$

B. Schwerpunktinvarianz: $\sum_i m_i \mathbf{x}_i(t) = \text{const}$

Mit konstruktiv einfachster Wahl (gleicher Hub, gegenläufige Eigenbewegung)
folgt $m_c = m_w$, beide Bedingungen automatisch erfüllt.

**Rekursive Formel** für Counter-Masse einer Achse $i$:

$$
\boxed{\;m_{c,i} = m_{w,i} + \sum_{j \in \text{children}(i)} \big( m_{w,j} + m_{c,j} \big)\;}
$$

mit `children(i)` = alle direkt von Achse $i$ getragenen Komponenten
(eigene Wagenmasse plus alle inneren Achsen plus deren Counter-Massen).

**Anwendung auf WMAN-Auslegung:**

| Achse | Trägt im Welt-System Reaktion auf … | $m_\text{below}$ [kg] | Counter [kg] |
|:---:|---|:---:|:---:|
| Z | Y-Wagen | 8,8 | **8,8** |
| Y | X-Wagen | 20,6 | **20,6** |
| X | Strukturträger / Drohne | 46,2 | **46,2** |
| **Summe Counter** | | | **75,6** |

**Schritt-für-Schritt-Ableitung (zum Nachvollziehen):**

```
m_innen = m_tool + m_spindle + m_B + m_C
        = 0,3 + 2,5 + 2,0 + 2,0
        = 6,8 kg

m_below_Z = m_Z_w + m_innen
          = 2,0 + 6,8
          = 8,8 kg
m_cZ = 8,8 kg

m_below_Y = m_Y_w + m_below_Z + m_cZ
          = 3,0 + 8,8 + 8,8
          = 20,6 kg
m_cY = 20,6 kg

m_below_X = m_X_w + m_below_Y + m_cY
          = 5,0 + 20,6 + 20,6
          = 46,2 kg
m_cX = 46,2 kg
```

**Kinematik gesamt:** Strukturen (24,4 kg) + Counter-Massen (75,6 kg)
= **100,0 kg**.

⊳ **Konstruktive Realisierung der Counter-Massen** — zwei Varianten zur
späteren Wahl:

| Variante | Beschreibung | Vorteile | Nachteile |
|---|---|---|---|
| **V1 — Riemenkopplung** | Wagen und Counter über Zahnriemen verbunden, *ein* Antrieb für beide | Newton-3 passiv mechanisch garantiert; weniger Antriebe | Riemenspiel/-dehnung kann Newton-3 stören; großer Antrieb erforderlich |
| **V2 — Zwei Linearmotoren entkoppelt** | Wagen und Counter haben separate Linearmotoren, regelungstechnisch synchronisiert | Kein Riemenspiel; zwei kleinere Motoren statt eines großen | Reglerfehler kann Newton-3 stören |

⊳ **Empfehlung Variante 2** — konstruktiv stimmiger mit
Linear-Direkt-Antrieben. Finale Entscheidung erst in der
Konstruktionsphase.

## 21.6a Kraftlinien-Anforderung an die Counter-Pakete (L3)

Die Newton-3-Massenkompensation $m_c = m_\text{below}$ aus Kapitel 21.6
ist eine *notwendige*, aber nicht *hinreichende* Bedingung. Zusätzlich
muss gelten, dass die **resultierende Kraftlinie** des Counter-Pakets
mit der Kraftlinie des Nutz­pakets übereinstimmt — sonst entsteht trotz
$\sum F = 0$ ein Kräftepaar:

$$
M_\text{stör} = F \cdot \Delta\bar{y}
$$

Konstruktive Spec: Der **massengewichtete Schwerpunkt** des Counter-Pakets
in den nicht-bewegten Achsen muss dem Nutz­paket entsprechen:

$$
\bar{y}_\text{counter} = \bar{y}_\text{nutz} = \frac{\sum m_i y_i}{\sum m_i}
$$

und analog für $\bar{z}$.

**Beispiel — X-Achse der WMAN-Kinematik:**

Das X-Nutzpaket besteht aus drei Subsystemen mit unterschiedlichen
y-Schwerpunkten (Werte aus konstruktiver Auslegung, beispielhaft):

| Subsystem | Masse [kg] | y-Schwerpunkt [mm] |
|---|:---:|:---:|
| X-Wagen + Y-Schiene | 5 + 3 + 20,6 = 28,6 | -50 |
| Z-Subbaum (Z-Wagen + Counter-Z + Innenpaket) | 8,8 + 8,8 = 17,6 | -100 |
| Innenpaket (Spindel + B/C + Werkzeug) | 6,8 | -325 |
| **Summe** | **53,0** | – |

Massengewichteter Schwerpunkt:

$$
\bar{y}_\text{nutz,X} = \frac{28{,}6 \cdot (-50) + 17{,}6 \cdot (-100) + 6{,}8 \cdot (-325)}{53{,}0}
\approx -100~\text{mm}
$$

→ **Das Counter-X-Paket muss seinen Schwerpunkt bei y ≈ -100 mm haben**,
nicht beim simplen "irgendwo unten an der Drohne". Bei einer Beschleunigung
von 9,8 m/s² mit 906 N Antriebskraft würde ein Schwerpunkt­fehler von
nur 30 mm bereits ein Kräftepaar von $906 \cdot 0{,}03 = 27$ Nm erzeugen
— das ist ~9 % der Drohnen-Drehmoment­kapazität und damit
*nicht* zu vernachlässigen.

⊳ **Konstruktive Konsequenz:** Das Counter-Paket darf nicht als
einzelner kompakter Block ausgeführt werden, sondern muss als
**verteilte Masse** mit korrekter Schwerpunkt­verteilung in
y und z konstruiert werden. Bei Variante 2 (zwei Linearmotoren)
kann dies durch **mehrere Counter-Teilmassen entlang der Achse**
realisiert werden, deren Summen­schwerpunkt mit dem Nutz­paket
übereinstimmt.

⚠ **Verifikation in der Konstruktionsphase:** Per CAD-Schwerpunkt­berechnung
muss für jede Achs­stellung gelten:

$$
\left| \bar{y}_\text{counter}(q) - \bar{y}_\text{nutz}(q) \right| < 5~\text{mm}
$$

Dies ist eine **harte Konstruktions­vorgabe**. `[neu, basiert auf
Trägheits­analyse 30.04.2026]`

## 21.6b Trägheitstensor-Variation — quantitative Bewertung (L3)

Selbst bei perfekter Kraft- und Momenten­kompensation (Newton-3 erfüllt)
ändert sich der **Trägheits­tensor** der Bearbeitungs­kinematik mit den
Achs­stellungen. Für die Hauptträgheiten gilt mit Wagenmasse $M$ am
Hebel $q$ plus Counter-Masse $M$ bei $-q$:

$$
\Delta I_{aa}(q) = 2 M q^2
$$

Bei der WMAN-Kinematik mit Hebel $q_\text{max} = \pm 250$ mm summieren
sich die Beiträge aller drei Achsen:

| Hauptträgheit | Beiträge | $\Delta I_\text{max}$ [kg·m²] |
|---|---|:---:|
| $\Delta I_{xx}$ | $2 M_Z q_z^2 + 2 M_Y q_y^2$ | 3,7 |
| $\Delta I_{yy}$ | $2 M_X q_x^2 + 2 M_Z q_z^2$ | 6,9 |
| $\Delta I_{zz}$ | $2 M_X q_x^2 + 2 M_Y q_y^2$ | 8,4 |

Bezogen auf die Drohnen-Gesamt­trägheit (~25 kg·m² Schätzung) sind das
**bis zu 33 % Variation**.

### Erzeugt das Störmomente auf die Drohne?

Die Eulergleichung für Drehbewegung lautet:

$$
\mathbf{M}_\text{ext} = \mathbf{I}(q) \dot{\boldsymbol{\omega}}
+ \boldsymbol{\omega} \times \mathbf{I}(q) \boldsymbol{\omega}
+ \dot{\mathbf{I}}(q) \boldsymbol{\omega}
$$

Drei Terme mit unterschiedlicher Bedeutung:

1. **$\mathbf{I}\dot{\boldsymbol{\omega}}$** — bestimmt die *Reaktions­geschwindigkeit*
   auf Drehmoment­befehle. Größeres $\mathbf{I}$ → trägere Drohne. Aber:
   das ist *keine Störung*, sondern eine Streckeneigenschaft.
2. **$\boldsymbol{\omega} \times \mathbf{I}\boldsymbol{\omega}$** — gyroskopischer
   Term. Tritt nur bei *gleichzeitigen* Drehungen auf. Im Hover ist
   $\boldsymbol{\omega} \approx 0$ und damit dieser Term ~0.
3. **$\dot{\mathbf{I}}\boldsymbol{\omega}$** — der einzige *Stör-erzeugende* Term.
   Tritt nur auf, wenn $\mathbf{I}$ sich zeitlich ändert UND die Drohne
   gleichzeitig rotiert.

### Quantitative Bewertung

| Szenario | $\dot{I}$ [kg·m²/s] | $\omega$ [rad/s] | Störmoment | % Drohnen­kapazität |
|---|:---:|:---:|:---:|:---:|
| Stationärer Hover (Achsen still) | 0 | 0 | **0 Nm** | **0 %** |
| DED-/Fräs-Bahn 50 mm/s + Drohnen­korrektur 17°/s | 2,3 | 0,3 | **0,7 Nm** | **0,2 %** |
| Worst Case: Vollausschlag + voll Schwenk gleichzeitig | 46 | 1,0 | **46 Nm** | **15 %** |

⊳ **Zentrale Erkenntnis:** Im **Hover ohne Achs­bewegung** und bei
**Bearbeitungs­geschwindigkeiten** (typisch 10-100 mm/s) erzeugt die
Trägheitstensor-Variation **praktisch keine Stör­momente**. Der
Worst-Case mit gleichzeitig schneller Drohnen­drehung und Voll­ausschlag­fahrt
ist operativ ausschließbar — diese Phasen werden nicht überlappt.

### Warum das Schwerelosigkeits-Bild richtig ist

In freier Schwebe (analog Schwerelosigkeit, weil die Erdgravitation nur
auf den Schwerpunkt wirkt) gilt: Die Drohne wird durch **Kräfte und
Momente** gestört, nicht durch Trägheit. Trägheit beeinflusst die
*Reaktionsgeschwindigkeit* auf Störungen, nicht ihre *Existenz*. Mit
Newton-3-konformer Counter-Massen-Auslegung ist die Drohne mechanisch
entkoppelt vom Bearbeitungs­vorgang — das ist die wesentliche
Anforderung. Eine moderne Drohnen­regelung (Gain-Scheduling auf $q$,
robuste $H_\infty$-Auslegung, oder MPC) verkraftet eine 33 %-Variation
des Trägheits­tensors mühelos.

### Zusätzliche Schutzschicht durch Variable-Pitch-Architektur

Die Variable-Pitch-Kompensations­rotoren am Endeffektor mit
$\tau_p = 5$ ms / $f_{BW} = 31{,}8$ Hz (Kapitel 21.23a.2) sind
**Faktor 2 schneller als die Drohnen-Lage­regelung** (15 Hz). Selbst
wenn doch ein Restmoment durch $\dot{\mathbf{I}}\boldsymbol{\omega}$ entstünde,
würden die Variable-Pitch-Rotoren das **lange vor der Hauptdrohne
kompensieren** — also bevor die Lage überhaupt beeinträchtigt wird.

⊳ **Auslegungsentscheidung:** Für WMAN Phase 1–3 ist die einfache
Counter-Massen-Lösung (mit korrekten Kraftlinien gemäß Kapitel 21.6a)
**ausreichend**. Eine aktive Trägheits­kompensation durch differentielle
Spreizung der Counter-Pakete (siehe Patentfamilie 1, Aspekt B) wird
als *konstruktive Option* für Phase 4–5 dokumentiert, falls
Hochpräzisions-Mikro­bearbeitung mit Sub-µm-Anforderungen an die
Drohnen­lage gefordert wird.

`[neu, Sitzung 30.04.2026 — Antwort auf vertiefte Trägheits­tensor-Analyse]`

## 21.6c Anordnungs­geometrie der Variable-Pitch-Kompensations­rotoren (L3)

⊳ **Status:** Diese Stufe wurde in Sitzung 04.05.2026 ergänzt, nachdem
das Idealbild des Kraftnebenschlusses am TCP einer kritischen Prüfung
unterzogen wurde. Das Freikörperbild aus Kapitel 21.6a ist statisch
korrekt, geht aber von **kollinearen Wirkungslinien** zwischen
Prozesskraft und Kompensations­schub aus — eine Annahme, die
geometrisch nicht trivial einzuhalten ist.

### 21.6c.1 Das Hebelarm-Problem

Reale Geometrie: Variable-Pitch-Propeller können nicht *im* Werkzeug
sitzen, sondern müssen daneben oder darüber montiert sein. Der Versatz
zwischen Wirkungslinie der Prozesskraft (am TCP) und Wirkungslinie des
Kompensations­schubs (am Propeller-Mittelpunkt) ist konstruktiv
typischerweise **10–30 cm**.

Das ergibt ein **Restmoment** auf den Drohnenrahmen:

$$M_\text{rest} = F_p \cdot d_\text{lever}$$

Größenordnung: Bei $F_p = 100$ N und $d_\text{lever} = 20$ cm ergeben
sich **20 Nm**. Bei einem Trägheits­moment der Drohne um die
Pitch-Achse von $I_\text{D} \approx 8\text{–}12$ kg·m² (DJI FlyCart
100 mit Kinematik) wirkt eine Winkel­beschleunigung von etwa
**2 rad/s²**. In 100 ms wäre die Schräglage bereits **11°** — das ist
inakzeptabel für die Bearbeitungs­präzision.

⚠ **Konsequenz:** Eine reine Punktkraft-Kompensation mit einem einzigen
Propeller löst das Problem nicht. Die Anordnungs­geometrie muss das
Restmoment aktiv eliminieren.

### 21.6c.2 Vier Anordnungs­varianten

#### Variante A — Propeller-Paar symmetrisch zur Werkzeugachse

Zwei Variable-Pitch-Propeller, geometrisch **spiegelsymmetrisch** um
die Werkzeug-Wirkungslinie angeordnet. Beide pushen in die gleiche
Richtung (gegen die Prozesskraft), aber mit **gegensinnigem
Moment­anteil**:

$$M_\text{netto} = F_{p1} \cdot d - F_{p2} \cdot d = 0 \quad \text{wenn } F_{p1} = F_{p2}$$

Die Resultante wirkt als reine Kraft auf der gewünschten
Wirkungslinie, ohne Moment.

| Aspekt | Bewertung |
|---|---|
| Mechanische Komplexität | mittel (zwei Propeller statt einer) |
| Regelungs­komplexität | niedrig (rein geometrische Lösung) |
| Bauraum­bedarf | mittel-hoch (zwei Propeller-Standorte am Endeffektor) |
| Energieeffizienz | gut (jeder Propeller liefert nur halbe Kraft) |
| Einsatzbereich | Bearbeitung mit klar definierter Hauptkraft­richtung (Fräsen, DED) |

→ **Standard-Konfiguration für WMAN Phase 1–3.**

#### Variante B — Einzelner Propeller mit Hauptrotor-Differential­kompensation

Variable-Pitch-Propeller weit über der Werkzeug-Wirkungslinie. Das
Restmoment wird **bewusst** zugelassen und durch differentielle
Schub­verteilung der Hauptrotoren der Drohne kompensiert.

| Aspekt | Bewertung |
|---|---|
| Mechanische Komplexität | niedrig (nur ein Propeller) |
| Regelungs­komplexität | hoch (Hauptrotor-Differential muss schnell genug sein) |
| Bauraum­bedarf | niedrig |
| Energieeffizienz | mittel (Hauptrotoren arbeiten zusätzlich gegen Moment) |
| Einsatzbereich | begrenzt — Hauptrotoren haben $\tau_v \approx 80$ ms, Restmoment muss niederfrequent sein |

⚠ Die Bandbreite des Hauptrotor-Differentials ist Faktor ~16 langsamer
als der Variable-Pitch ($\tau_v \approx 80$ ms vs. $\tau_p \approx 5$
ms). Diese Variante eignet sich nur, wenn das Restmoment durch
Bandbreiten-Trennung vom hochfrequenten Bearbeitungs­signal
abgekoppelt ist (DC-Theorem aus Kapitel 21.3).

#### Variante C — Vier kleine Propeller in Tetraeder-Anordnung

Vier Variable-Pitch-Propeller in 3D-Anordnung um den Endeffektor — als
**vollständiger 6-DoF-Aktuator** am TCP. Erlaubt beliebige Kraft (3
Translation) und beliebiges Moment (3 Rotation) an der Bearbeitungs­
stelle zu erzeugen.

| Aspekt | Bewertung |
|---|---|
| Mechanische Komplexität | hoch (vier Propeller-Standorte) |
| Regelungs­komplexität | mittel (Standard-Allokationsmatrix für 6-DoF) |
| Bauraum­bedarf | hoch |
| Energieeffizienz | gut (verteilte Last) |
| Einsatzbereich | maximale Flexibilität — Fräsen mit Vorzeichen­wechsel,
                   Querkräfte, kombinierte Bearbeitungs­modi |

→ **Konstruktive Option für Phase 4–5,** wenn komplexere
Bearbeitungs­profile (z.B. Konturfräsen mit häufigen Richtungs­
wechseln) abgedeckt werden müssen.

#### Variante D — Hybride Konfiguration

Kombination aus Variante A (zwei Propeller symmetrisch zur
Hauptkraft­richtung) und Variante B (Hauptrotor-Differential für
Quer­kräfte und Vorzeichen­wechsel). In der Praxis wahrscheinlich die
realistischste Lösung für WMAN, weil sie die mechanische Einfachheit
von A mit der Flexibilität von B verbindet.

### 21.6c.3 Auslegungs­kriterien

Für die Standard-Konfiguration (Variante A) ergeben sich konkrete
Auslegungs­regeln:

| Parameter | Auslegungsregel | Begründung |
|---|---|---|
| Propeller-Anzahl | 2 (für Hauptkraft­richtung) | Moment­ausgleich rein geometrisch |
| Hebelarm $d$ pro Propeller | 50–150 mm | klein genug für kompakten TCP, groß genug für Stabilität |
| Schub pro Propeller | $F_p / 2 + 30\%$ Reserve | Reserve für asymmetrische Bedingungen |
| Drehzahl | 15–20 k U/min | aus $\tau_p \approx 5$ ms und Blattgeometrie |
| Propeller-Durchmesser | 80–120 mm | klein genug für Bauraum, groß genug für Effizienz |
| Anordnungsebene | senkrecht zur Hauptkraft­richtung | maximaler Hebelarm-Ausgleich |

### 21.6c.4 Offene Engineering-Fragen für Phase 2

Für die Phase-2-Validierung des SPRIND-Projekts sind folgende Fragen
offen und gehören in das CFD-/Hardware-in-the-Loop-Arbeitspaket:

1. **Aerodynamische Interferenz** zwischen den zwei symmetrischen
   Propellern (Variante A) bei kleinem Abstand $2d$
2. **Boden- bzw. Werkstück­effekt** auf die Effektivität der
   Kompensation, wenn der Propeller nahe am Werkstück arbeitet
3. **Wechsel­wirkung** zwischen den kleinen Variable-Pitch-Propellern
   und den großen Hauptrotoren der Drohne (Downwash-Interferenz)
4. **Optimales Steuerungs­verhalten** beim Übergang zwischen Vorsteuerung
   (CAM-Pfad) und reaktiver Kompensation (DOB-Restkraft)
5. **Robustheit** der Anordnungs­geometrie gegen Werkstück-
   Inhomogenitäten und unvorhergesehene Prozessabweichungen

### 21.6c.5 Patentrelevanz

Diese Anordnungs­frage ist **patentrelevant** und ergänzt Patentfamilie
1 (Mehrebenen-Kraftkompensations-Kaskade) um einen neuen
Schutzanspruch. Konkret schutzfähig:

- **Variante A** als geometrische Anordnungs­lösung zur
  Moment­kompensation (keine zusätzliche Regelung nötig)
- **Variante C** als vollständig aktuierter 6-DoF-TCP-Manipulator
- **Hybride Variante D** als Kombination mit klarem Frequenz­bereich-
  Splitting

Der Aspekt wird im Patent-Briefing für Jan in der nächsten Iteration
ergänzt.

⊳ **Master-Pfad-Festlegung:** Für WMAN Phase 1–3 wird **Variante A
(Propeller-Paar symmetrisch)** als Standard-Konfiguration angenommen.
Variante D bleibt als Erweiterungs­pfad in der Auslegungs­dokumentation
vermerkt, falls sich in der Phase-2-Simulation Querkraft-Anforderungen
ergeben, die mit Variante A allein nicht abgedeckt sind.

`[neu, Sitzung 04.05.2026 — Anordnungs­geometrie als Antwort auf das Hebelarm-Problem]`

## 21.7 Stufe F — Antriebskräfte und Motorwahl (L3)

Pro Linearachse mit Vollausgleich (Wagen + Counter werden simultan
beschleunigt):

$$
F_\text{Antrieb} = \big(m_\text{below} + m_\text{counter}\big) \cdot a = 2 \cdot m_\text{below} \cdot a
$$

Bei Auslegungs­beschleunigung 1 g:

| Achse | $m_\text{below}$ [kg] | $F_\text{Antrieb}$ [N] | Motorempfehlung | Spitzenkraft | Reserve |
|:---:|:---:|:---:|---|:---:|:---:|
| Z | 8,8 | **173** | AL8050 | 500 N | 2,9 × |
| Y | 20,6 | **404** | AL8060 | 750 N | 1,9 × |
| X | 46,2 | **906** | AL8090 | 1.500 N | 1,7 × |

**Verteilung bei Variante 2 (zwei Motoren pro Achse):** Jeder Motor
trägt die halbe Kraft (87 N für Z, 202 N für Y, 453 N für X) — damit
sind in V2 deutlich kleinere Linearmotoren ausreichend.

## 21.8 Stufe G — Drehmomente B/C (L3)

| Achse | Was dreht mit | $I$ grob [kg·m²] | $\alpha$ [rad/s²] | Drehmoment [Nm] | Kompensation |
|:---:|---|:---:|:---:|:---:|---|
| **B** (innen, um Y) | Werkzeug + Halter ($m=0{,}3$, $r\approx 0{,}1$ m) | 0,003 | 20 | 0,12 | mech. (kompaktes Schwungrad <0,5 kg) |
| **C** (mittlere, um Z) | B + Spindel + Werkzeug ($m=4{,}8$, $r\approx 0{,}15$ m) | 0,108 | 20 | 4,3 | regelungstechnisch über Drohnenlage |

⊳ **Auslegungsentscheidung C-Drehmoment:** 4,3 Nm ist klein gegenüber
den Linearkraft-Reaktions­momenten der Drohne (~100–500 Nm Größenordnung).
Drohnen-Lageregelung mit 15 Hz Bandbreite kompensiert das problemlos.
Ein mechanisches C-Schwungrad würde 3–4 kg Innenpaket­masse kosten —
also rund 25 kg Gesamtmasse zusätzlich. Die regelungstechnische
Lösung ist eleganter.

## 21.9 Stufe H — MTOW-Bilanz (L2)

| Position | Masse [kg] |
|---|:---:|
| Strukturen Kinematik | 24,4 |
| Counter-Massen | 75,6 |
| **Kinematik gesamt** | **100,0** |
| Drohne leer (DJI-FC100-Klasse) | 60,0 |
| Pufferakku DB2160 (Single) | 14,7 |
| Reserve Drohnenanteil | 5,3 |
| **Drohnenanteil gesamt** | **80,0** |
| **MTOW** | **180,0** |

⚠ **Aktueller Stand: 10 kg über DJI-Performance-MTOW von 170 kg.**
Auflösungsoptionen siehe Kapitel 4.4 — einfachste: Innenpaket um
1,25 kg reduzieren (Hebel × 8, siehe nächste Tabelle), z.B. durch
kompaktere Spindel.

## 21.10 Stufe I — Sensitivitätstabelle (Hebel pro Komponente) (L3)

Wieviel Gesamtmasse spart 1 kg Reduktion an einer Komponente?

| Komponente | + 1 kg → Gesamtmasse + … | Hebel |
|---|:---:|:---:|
| Werkzeug + Halter | + 8 kg | × 8 |
| Spindel | + 8 kg | × 8 |
| B-Achse | + 8 kg | × 8 |
| C-Achse | + 8 kg | × 8 |
| Z-Wagen | + 8 kg | × 8 |
| Y-Wagen | + 4 kg | × 4 |
| X-Wagen | + 2 kg | × 2 |
| Strukturträger | + 1 kg | × 1 |

→ **Konstruktive Konsequenz:** Innen so leicht wie möglich (jedes Kilo
zählt 8-fach), außen darf schwer werden (jedes Kilo nur 1- bis 2-fach).
Das ist **die zentrale Konstruktionsregel** für fliegende
Werkzeugmaschinen mit Vollausgleich.

## 21.11 Stufe J — Hover-Leistung (L3)

Mit DJI-FC100-Propellerdurchmesser 1,575 m, MTOW 170 kg
(Performance-Spec):

$$
A_\text{eff} = 4 \cdot \pi \cdot 0{,}7875^2 = 7{,}79~\text{m}^2
$$

$$
T_\text{hover} = m \cdot g = 1668~\text{N}
$$

$$
P_\text{ideal} = \sqrt{\frac{T^3}{2 \rho A_\text{eff}}} = 15{,}6~\text{kW}
$$

$$
P_\text{el,hover} \approx \frac{P_\text{ideal}}{\text{FoM} \cdot \eta_\text{coax} \cdot \eta_\text{motor}} + 1~\text{kW} \approx \mathbf{31~\text{kW}}
$$

mit FoM = 0,75, $\eta_\text{coax}$ = 0,85, $\eta_\text{motor}$ = 0,82.

✓ **Realitätsabgleich:** DJI FC100 fliegt bei 150 kg MTOW mit ~17 kW —
damit hat die DJI-Propellerklasse eine reale Effizienz nahe der
Theorie. Unsere konservative Auslegung mit 31 kW enthält Reserven.

## 21.11a Reserve-Aufschlüsselung — die ~10 kW Differenz (L2)

Zwischen der theoretisch erreichbaren Hover-Leistung bei DJI-Effizienz
(~21 kW elektrisch) und unserer konservativen Auslegung (~31 kW)
liegen rund **10 kW Differenz**. Diese sind **nicht überdimensioniert**,
sondern strukturierter Bestandteil des Energie­budgets:

| Reserve-Posten | Leistung | Begründung |
|---|:---:|---|
| Bahn-Beschleunigung (vertikal/lateral) | ~3 kW | bei 1 g Manövern muss Drohne zusätzlichen Schub aufbringen |
| Bearbeitungskraft-Reaktion | ~1 kW | Endeffektor-Propeller kompensieren Bearbeitungskräfte (Kapitel 7), Drohne reagiert mit Schubmodulation |
| Counter-Massen-Beschleunigung | ~2 kW | 75 kg Counter-Massen kosten bei jeder Bahnbewegung kinetische Energie |
| Wind- und Boden­effekt-Reserve | ~2 kW | Boden­effekt-Strömungen unstetig, Werkstücknähe kritisch |
| System-Robustheit | ~2 kW | unmodellierte Verluste, Alterung, Toleranzen |
| **Summe Reserve** | **~10 kW** | |

→ **Die 31 kW sind nicht "Hover allein", sondern "Hover + reale
Dynamik einer fliegenden Werkzeugmaschine".** Im *stationären Schwebeflug
bei perfekter Atmosphäre* braucht die Drohne ~21 kW. Wir legen 50 % über
diesem Idealwert aus, um die genannten Reserven aufzubringen.

## 21.11b Modulare WPT-Leistungsanpassung (L2)

⊳ **Ein Schlüsselvorteil der granularen 2-kW-Strahler-Architektur:**
Die gesamte Bodenstation kann an die *aktuelle Drohnenlast* angepasst
werden, statt permanent auf Vollast zu laufen. Mit ~43 Strahlern in
2-kW-Stufen erhält das System einen "**Energie-Knopfregler**" mit
2-kW-Auflösung.

**Lastregime und aktive Strahleranzahl:**

| Drohnen-Zustand | Aktive Strahler | Optisch [kW] | DC an Drohne [kW] |
|---|:---:|:---:|:---:|
| Stationärer Hover ohne Bearbeitung | ~25 | 50 | ~21 |
| Hover + leichte Bearbeitung | ~30 | 60 | ~25 |
| Hover + volle Bearbeitung (Standard) | ~37 | 74 | ~31 |
| Spitzenlast (Bahnbeschl. + DED voll) | ~43 | 86 | ~36 |
| Reserve / Notmodus | ~33 | 66 | ~28 |

**Vorteile dieser Architektur:**

- **Im Mittel ~150 kW Wallplug-Bedarf** statt 210 kW Spitze — Strom­kosten
  und Kühlungsbedarf reduzieren sich proportional
- **Lebensdauer­verlängerung der Strahler** durch Teil­last­betrieb (typisch
  Faktor 2–3 mehr Betriebs­stunden bei 60 % Last)
- **Ausfall einzelner Strahler** wird durch Aktivierung von Reserve­einheiten
  unmittelbar kompensiert — System merkt es kaum
- **Dynamische Reservemobilisierung** bei Lastspitzen oder Bearbeitungs­impulsen
- **Sanfter Hochlauf** möglich: System kann mit wenigen Strahlern starten
  und schrittweise hochfahren — statt Volllast aus dem Stand

**Patentkandidat:** Diese **modulare Lastfolge­regelung der WPT-Strahler­anzahl
in Abhängigkeit der Drohnen­last** ist ein eigenständiger
Schutz­gegenstand (siehe Kapitel 11.4 — Erweiterung der Patentfamilie 4
WPT-Sicherheit).

## 21.12 Stufe K — Servomotor-Leistung Kinematik (L2)

Pro Achse bei Spitzenbeschleunigung 1 g und maximaler Verfahr­geschwindigkeit:

| Achse | $F_\text{Antrieb}$ [N] | $v_\text{max}$ [m/s] | $P_\text{Spitze}$ [W] |
|:---:|:---:|:---:|:---:|
| Z | 173 | 1 | 173 |
| Y | 404 | 1 | 404 |
| X | 906 | 1 | 906 |
| **Summe Spitze** | | | **~1,5 kW** |

RMS-Leistung über typische Bahnzeiten: etwa 30–50 % der Spitze, also
**~0,5–0,8 kW dauerhaft**.

## 21.13 Stufe L — DED-Druckkopf und Bordnetz (L2)

| Verbraucher | Leistung |
|---|:---:|
| Wire-DED-Druckkopf elektrisch | 0,3–2 kW (Werkstoff- und Auftragsraten­abhängig) |
| Bordrechner + Sensorik | ~1 kW |
| Reserve | ~2 kW |

## 21.14 Stufe M — Pufferakku-Auslegung (L2)

Bei DJI-FC100-Standard: **Single Battery DB2160 = 14,7 kg, 2,13 kWh**
(41 Ah @ 52 V).

| Lastregime | Energie für 5 min Autonomie | Akkugröße |
|---|:---:|:---:|
| Nur Hover (35 kW) | 2,9 kWh | 1,4 × DB2160 = 21 kg |
| Hover + Bearbeitung (37 kW) | 3,1 kWh | 1,5 × DB2160 = 22 kg |

⊳ **Auslegungsentscheidung:** **Single-Battery-Mode** mit DB2160 (14,7 kg)
für 3–4 min Autonomie reicht für Notlandung und kurze WPT-Aussetzer.
WPT versorgt im stationären Betrieb dauerhaft. Bei längeren autonomen
Phasen kann optional auf Dual-Battery-Mode (29,4 kg) skaliert werden.

⊕ **Erweiterungsoption Phase 4–5:** Größerer Akku mit ~30 kg Mehrgewicht
für 10 min Vollastautonomie, falls die Anwendung längere Aussetzer
erfordert. Iteration mit MTOW.

## 21.15 Stufe N — Gesamt-Drohnen-DC-Last (L2)

| Position | Wert |
|---|:---:|
| Hover (Stufe J) | 31 kW |
| Servomotoren RMS (Stufe K) | 1,5 kW |
| DED elektrisch | 1,5 kW |
| Bordnetz | 1 kW |
| Reserve | 2 kW |
| **Gesamt** | **~37 kW** |

⊳ **Auslegungswert WPT-Versorgung: 35 kW kontinuierlich.** Spitzen bis
40 kW über Pufferakku abgefangen, dann WPT-Nachladung in Wartephasen.

## 21.16 Stufe O — LPC-Array auf der Drohne (L3)

**LPC-Chip Spezifikation Broadcom AFBR-POC506A6:**

| Parameter | Wert |
|---|:---:|
| Aktive Fläche | 1 cm² (10 × 10 mm) |
| Wellenlänge | 1064–1070 nm |
| Wirkungsgrad bei 18 W | 55 % |
| Maximale optische Eingangsleistung | 36 W (1000 h Dauertest 36 W/cm²) |
| $V_\text{mpp}$ | ~6 V |
| $R_\text{mpp}$ | ~2 Ω |
| Verfügbarkeit | kommerziell (Broadcom) |

**Berechnung erforderliche Chipanzahl:**

$$
n_\text{Chips} = \frac{P_\text{LPC,opt,in}}{P_\text{Chip,opt,max}}
$$

| Größe | Wert |
|---|:---:|
| Drohnen-DC-Last (Stufe N) | 35 kW elektrisch |
| LPC-Ausgang elektrisch ($\eta_\text{DCDC} = 0{,}95$) | 36,8 kW |
| LPC-Eingang optisch ($\eta_\text{LPC} = 0{,}50$) | **74 kW** |
| Pro Chip optisch (Datenblatt) | 36 W |
| **Anzahl Chips total** | **~2.060** |

**Verteilung auf 4 Receiver** (einer pro Drohnenarm — siehe Bild
Draufsicht):

| Größe pro Receiver | Wert |
|---|:---:|
| Optische Leistung | 18,5 kW |
| Anzahl Chips | ~514 |
| Aktive Fläche | 514 cm² |
| Receiver-Durchmesser (rund) | **256 mm** |
| Verlustwärme zu kühlen | ~9,3 kW |
| Bestromungsleistung elektrisch | ~9,2 kW |

⊳ **Auslegungsentscheidung 4 Receiver:** Verteilte Anordnung an den
Drohnenarmen (siehe Bilddraufsicht), redundant gegen einzelnen Tracking-
oder LPC-Ausfall, gleichmäßig verteilte Massenbelastung. Alternative
"1 großer Receiver" wäre einfacher in der Strahlführung, aber riskanter
(single point of failure) und mechanisch schwieriger (zentral oben auf
der Drohne, Kollision mit Kinematik).

⚠ **Kühlung pro Receiver:** ~9 kW Verlustwärme. Realisierung mit
Heatpipe + Lüfter passiv möglich (~1 m² Lamellenfläche), Wasserkühlung
optional. Detail in Konstruktionsphase.

## 21.17 Stufe P — Strahltransfer Boden → Drohne (L2)

| Größe | Wert |
|---|:---:|
| Optische Leistung am LPC-Eingang (alle Receiver) | 74 kW |
| Empfängeroptik-Wirkungsgrad $\eta_\text{opt}$ | 0,95 |
| Atmosphärische Transmission $\eta_\text{atm}$ (Halle, 5–50 m) | 0,92 |
| Strahler-Ausgang gesamt | **~85 kW optisch** |
| Pointing-Genauigkeit (aus 9-Gimbal-Demonstrator) | < 1 mrad |

## 21.18 Stufe Q — Faserlaser-Quellen (Strahler) (L3)

⊳ **Auslegungsentscheidung: 2-kW-China-Faserlaser** als Strahler-Einheit
(Raycus, MAX, MCWlaser-Klasse, 1080 ± 10 nm).

| Parameter pro Strahler | Wert |
|---|:---:|
| Optische Leistung | 2 kW |
| Wirkungsgrad WPE | ~40 % (Yb-Faserlaser) |
| Elektrische Eingangsleistung | ~5 kW |
| Listenpreis | 3.000–5.000 € |
| Wassergekühlt | ja, ~3 kW Kühlleistung |

**Anzahl Strahler:**

$$
n_\text{Strahler} = \frac{P_\text{emit,opt}}{P_\text{Strahler,opt}} = \frac{85~\text{kW}}{2~\text{kW}} = 43
$$

(38 + 10 % Reserve = ~43; aufgerundet 44)

✓ **Konsistenz mit 9-Gimbal-Demonstrator:** Was hatte ursprünglich
9 × 4 × 2 kW = 72 kW optisch ausgelegt. Mit der korrekten Hover-Leistung
ist das fast genau die richtige Größenordnung. Die 9-Gimbal-Architektur
war **von Anfang an für die korrekte Drohne ausgelegt** — die zwischen­zeitliche
Drake-Modellierung mit zu kleinen Propellern hatte das überschattet.

## 21.19 Stufe R — Lasertracking-Anlage (L2)

⚠ **Detailauslegung in eigener Sitzung (Sensorik-Kapitel).** Kurzer
Stand:

| Größe | Wert | Notiz |
|---|:---:|---|
| Anzahl Tracker | 2 (TCP + Drohne) | Hexagon Leica AT960 oder vergleichbar |
| TCP-Pose-Genauigkeit | 10 µm | bei 200 Hz Update |
| Drohnenpose-Genauigkeit | 100 µm | sekundäre Messung |
| Update-Rate | 200 Hz | begrenzt durch Tracker-Hardware |
| Latenz | 1 ms | bis Anwender-Output |

## 21.20 Stufe S — Steuerungs- und Computing-Hardware Boden (L2)

| Komponente | Funktion | Leistung |
|---|---|:---:|
| Master-Controller (Beckhoff CX) | EtherCAT-Master, Echtzeit | ~0,1 kW |
| Pointing-Controller pro Strahler | Gimbal-Lageregelung | ~0,03 kW × 43 = 1,3 kW |
| Datenfusion / Tracker-Integration | KF + EKF, Synchronisation | ~0,5 kW |
| Sicherheitsschaltung (SPS) | Verriegelung, Notabschaltung | ~0,1 kW |
| **Gesamt Computing/Steuerung** | | **~2 kW** |

## 21.21 Stufe T — Bodenstation Gesamt-Anschlussleistung (L3)

| Position | Wert |
|---|:---:|
| Strahler-Ausgang optisch | 85 kW |
| Elektrische Leistung Strahler ($\eta_\text{WPE} = 0{,}40$) | 213 kW |
| Strahler-Kühlsystem (~30 % der Wärme aktiv abführen) | ~25 kW |
| Computing/Steuerung (Stufe S) | 2 kW |
| Tracker-Anlage | 1 kW |
| Reserve | 5 kW |
| **Wallplug-Anschlussleistung Spitze** | **~210 kW elektrisch** |
| **Mittelwert mit Lastfolgeregelung** | **~150 kW elektrisch** |

→ Anschluss als **400-V-Drehstrom** mit ~300 A pro Phase. Zwei
gleichwertige Versorgungs­optionen werden im nächsten Unterkapitel
diskutiert.

## 21.21a Stromversorgung der Bodenstation — zwei Optionen (L3)

### Option 1 — Stationärer Industrieanschluss

| Aspekt | Wert |
|---|:---:|
| Anschlussart | 400-V-Drehstrom, NSHV oder Mittelspannung |
| Investition einmalig | 30.000–100.000 € (Trafo, Anschluss, Verkabelung) |
| Stromkosten | ~0,15–0,25 €/kWh (Industriestrom) |
| Kosten pro Stunde (150 kW Mittel) | ~30 €/h |
| Mobilität | **keine** — Bodenstation ortsgebunden |

### Option 2 — Mobiler Diesel-Generator

⊳ **Auslegungsentscheidung:** **Hahn & Sohn HDE250RST3** (oder
vergleichbarer Industrie­generator) als alternative Stromversorgung.
Diese Option ist für die WMAN-Anwendung **strategisch entscheidend**,
weil sie die Vision der ortsunabhängigen mobilen Manufaktur erst
vervollständigt.

| Parameter HDE250RST3 | Wert |
|---|:---:|
| Höchstleistung | **275 kVA / 220 kW** (passt zur 210-kW-Spitze!) |
| Nennleistung Dauer | 250 kVA / 200 kW |
| Spannung | 230 V / 400 V Drehstrom |
| Nennstrom | 361 A |
| **Tankvolumen** | **530 L Diesel** |
| Geräuschpegel Lpa (7 m) | 72 dB |
| Lebensdauer | ~5.000–10.000 h (Major Service) |
| Anhängerausführung | ja |
| Listenpreis (gebraucht) | ~25.000–40.000 € |

**Verbrauch und Reichweite:**

| Lastregime | Spez. Verbrauch | Reichweite mit 530-L-Tank |
|---|:---:|:---:|
| Stationärer Hover (~50 kW) | ~16 L/h | ~33 h |
| Mittelwert mit Bearbeitung (150 kW) | ~38 L/h | ~14 h |
| Spitzenlast (220 kW) | ~59 L/h | ~9 h |

**Wirtschaftlichkeit pro Stunde:**

| Position | Wert |
|---|:---:|
| Diesel (150 kW Mittel, 1,50 €/L) | 56 €/h |
| Abschreibung Generator (35.000 € auf 5.000 h) | 7 €/h |
| Wartung, Öl, Filter | 1,5 €/h |
| **Vollkosten Bodenstation** | **~65 €/h** |

→ Diesel ist etwa **doppelt so teuer pro Stunde wie Hallenstrom** (65
€/h vs. ~34 €/h Vollkosten Halle). Diese Differenz ist aber durch
**Mobilität, Outdoor-Einsatz und Genehmigungs­freiheit** mehr als
ausgeglichen — siehe nächstes Kapitel.

## 21.21b Strategischer Wert der Diesel-Versorgung (L1)

⊕ **Die Diesel-Bodenstation auf Anhänger schließt die Lücke der
WMAN-Vision.** Bisher hatten wir das Spannungsfeld:

> WMAN-Vision: "Maschine zum Bauteil statt Bauteil zur Maschine"
>
> ABER: Bodenstation braucht 210 kW Wallplug = stationärer Industrieanschluss

Die Diesel-Lösung **macht WMAN endlich vollständig ortsunabhängig:**

- **Bauteil bleibt vor Ort** (Tunnel, Brückenpfeiler, entlegene Werkhalle, DB-Netz-Weiche)
- **Drohne fliegt zum Bauteil**
- **Bodenstation kommt auch zum Bauteil** — auf Anhänger, von Pickup gezogen
- **Strom wird vor Ort aus Diesel erzeugt**

**Konkrete Erstanwendung DB-Netz-Weichenreparatur** (bestehende
Marktbeziehung Was/Picum):

```
Wartungstrupp fährt mit Pickup + 2 Anhängern an die Weiche
   |
   +-- Anhänger 1: Bodenstation (Generator + WPT-Strahler-Array)
   +-- Anhänger 2: Drohne + Werkstoff + Steuerstand
   |
   v
Aufbau in 30-60 Minuten
   |
   v
Reparatur in 1-3 Stunden
   |
   v
Abbau und Weiterfahrt zur nächsten Weiche
```

**Damit ist eine Weiche/Tag wirtschaftlich machbar** — Diesel-Kosten
~200–400 € pro Reparatur sind vernachlässigbar gegen den Wert der
in-situ-Reparatur (Sperrungs­vermeidung, kein Schienen­transport).

**Konsistenz mit DJI-FC100-Plattform:** Auch die Bearbeitungs­drohne
ist mobil im Pickup-Format transportabel (3,2 m diagonal,
zusammen­klappbar). Das gesamte WMAN-System ist **roadable** im
Sinne der amerikanischen Aerospace-Tradition — passt auf Anhänger und
in eine normale Werkstatthalle.

⊳ **Patentkandidat:** **Mobile WMAN-Bearbeitungseinheit auf
Anhänger­basis** mit integriertem Diesel-Generator, WPT-Strahler-Array
und Bearbeitungs­drohne als Transport-, Aufstell- und Betriebs­einheit.
Geschützt wären die *Integration* der Komponenten zu einer
einsatz­fertigen mobilen Manufaktur und die *Kommissionierungs-
und Aufbau­prozedur* von ~30 Min vor Ort.

## 21.22 Stufe U — Verifikations-Checks (L3)

Eine Liste *harter Plausibilitätsregeln*, die das Tool automatisch prüft:

| # | Regel | Wert | Status |
|:---:|---|:---:|:---:|
| 1 | T/W ≥ 1,4 (Mindestreserve) | 1,77 (mit DJI-FC100-Schub) | ✓ |
| 2 | Hover-Auslastung ≤ 60 % pro Motor | 56 % | ✓ |
| 3 | Massenausgleich Bilanz $\sum$ Newton-3 = 0 | erfüllt durch ratio = 1 | ✓ |
| 4 | DC-Theorem $\psi_\text{lag} = k\varphi_p$ | $k=1$, exakt | ✓ |
| 5 | DC-Theorem $\varphi_\text{eng} \leq \psi_\text{lag}$ | 0,287 < 1,049 | ✓ |
| 6 | Akku-Reichweite ≥ 3 min | ~3,5 min mit Single Battery | ✓ |
| 7 | Maximale Strom­dichte Bus-Schienen | 310 A bei 100 V → 50 mm² Cu | ✓ |
| 8 | LPC-Eingangsleistungsdichte ≤ Limit | 36 W/cm² (Datenblatt-Max) | ✓ |
| 9 | LPC-Verlustwärme ≤ Kühlkapazität | 9 kW pro Receiver, machbar mit aktiver Kühlung | ⚠ |
| 10 | Atmosphärische Transmission $\geq 0{,}90$ | 0,92 in Halle | ✓ |
| 11 | Augensicherheit (passive Divergenz) | bei Tracking-Verlust < Klasse 3R | ⚠ Detail |
| 12 | MTOW im Performance-Limit | 180 kg vs. 170 kg DJI-Spec | ⚠ knapp |

## 21.23 Iterations-Schleifen (Rückkopplungen) (L2)

Die Auslegungskette ist **nicht streng linear**. Drei wichtige
Rückkopplungen:

1. **Akku-Masse → MTOW → Hover-Leistung → Akku-Größe**
   (Stufe M → H → J → M).
   Bei Akku-Vergrößerung steigt MTOW, damit Hover-Leistung, damit
   nötige Akku-Energie. Konvergenz nach 2–3 Iterationen.

2. **LPC-Masse → MTOW** (Stufe O → H).
   Mehr Chips heißt mehr Receiver-Masse (1 Chip ≈ 5 g + Träger ≈ 20 g
   pro Chip). 2.060 Chips × 20 g = 41 kg. Aktuell als "Reserve
   Drohnenanteil 5,3 kg" angesetzt — das ist deutlich zu wenig.
   ⚠ **In Iteration 2 zu korrigieren.**

3. **Counter-Massen → MTOW → Antriebskräfte → Counter-Massen**
   (Stufe E → H → F → E).
   Stärkere Antriebe sind schwerer, was ihre Counter-Massen vergrößert.
   Diese Schleife konvergiert schnell, weil der Hebel nach außen
   abnimmt.

## 21.23a Aktuator-Zeitkonstanten und Bandbreiten (L3)

Die Reglerauslegung im nächsten Kapitel braucht als Input die
**Übertragungs­funktionen aller Aktuatoren**. Sie werden hier
*einmal kanonisch* festgelegt — alle anderen Kapitel verweisen
hierauf. Notation nach IEEE-Standard für regelungstechnische
Modellierung.

### 21.23a.1 Definitionen

PT1-Glied (Erste Ordnung):

$$
G(s) = \frac{K}{\tau s + 1}, \quad f_{BW} = \frac{1}{2\pi\tau}
$$

PT2-Glied (Zweite Ordnung):

$$
G(s) = \frac{K\,\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2},
\quad f_{BW} \approx \frac{\omega_n}{2\pi}
$$

mit $K$ = Verstärkungs­faktor, $\tau$ = Zeitkonstante,
$\omega_n$ = Eigen­frequenz, $\zeta$ = Dämpfungs­maß.

### 21.23a.2 Tabellarische Übersicht aller Aktuatoren

| Aktuator | Modell | Parameter | $\zeta$ | $f_{BW}$ |
|---|:---:|:---:|:---:|:---:|
| Hauptrotor vertikal (DJI FC100, $D=1{,}575$ m, Drehzahl­regelung) | PT1 | $\tau_v = 80$ ms | – | 2,0 Hz |
| **Variable-Pitch-Kompensationsrotor (Endeffektor, Pitch-Verstellung)** | **PT1** | $\boldsymbol{\tau_p = 5}$ **ms** | – | **31,8 Hz** |
| Linearmotor X/Y/Z (Beckhoff AL8000) | PT2 | $\omega_{n,l} = 200$ rad/s | 0,7 | 32 Hz |
| Counter-Motor X/Y/Z (V2 entkoppelt) | PT2 | $\omega_{n,c} = 200$ rad/s | 0,7 | 32 Hz |
| Drehachse B/C (Direktantrieb) | PT2 | $\omega_{n,r} = 400$ rad/s | 0,7 | 64 Hz |
| Spindel (HF-Asynchron) | PT1 | $\tau_s = 500$ ms | – | 0,32 Hz |
| DED-Druckkopf (Drahtvorschub) | PT1 | $\tau_d = 30$ ms | – | 5,3 Hz |
| IMU + Sensorfusion (Kalman-Filter) | PT1 | $\tau_i = 1$ ms | – | 159 Hz |
| Akku-Pufferdynamik (DC-Bus, Lastsprung) | PT1 | $\tau_b = 10$ ms | – | 16 Hz |

⊳ **Auslegungsentscheidung Variable-Pitch:** Die Endeffektor-
Kompensations­rotoren werden mit **Rotorblatt­verstellung (Variable Pitch)**
ausgeführt, *nicht* mit Drehzahl­regelung. Begründung:

- **Drehzahl­regelung** moduliert Schub über $\omega^2$, ist aber durch
  die Rotor­massen­trägheit auf $\tau \approx 20$–80 ms limitiert (Faktor
  4–16 langsamer als nötig)
- **Variable Pitch** hält die Rotor­drehzahl konstant ($\sim$ 8.000 rpm)
  und moduliert den Schub über den Anstellwinkel der Blätter — eine
  reine Servo-Bewegung am Rotorkopf
- Mit modernen BLDC-Direktantriebs-Pitchaktuatoren ($\sim$ 1–3 ms
  Servo-Zeit) plus aerodynamischer Lag von ~1,5 Rotorumdrehungen
  ($\sim$ 11 ms bei 8.000 rpm) ergibt sich eine Gesamt­zeit­konstante
  von **5 ms** — wie in den Drake-Simulationen ausgelegt
- Damit liegt die Variable-Pitch-Bandbreite (31,8 Hz) **gerade so
  oberhalb der Drohnen-Lageregelung** (15 Hz), d.h. die
  Bearbeitungs­kraft­kompensation ist **schneller als die Drohnen­dynamik**
  — Bearbeitungs­kräfte werden eliminiert, bevor sie die Drohnenlage
  stören können

Diese **Frequenz­trennung zwischen Bearbeitungs­kompensation und
Drohnen­regelung** ist die regelungstechnische Grundlage der
Mehrebenen-Kraftkompensations-Kaskade (Patentfamilie 1, Kapitel 11.2).
Ohne Variable Pitch wäre WMAN nicht möglich. `[Drake-Modell, $\tau_p = 5$ ms]`

### 21.23a.3 Sprungantworten

![Sprungantworten der WMAN-Aktuatoren](figures/wman_step_responses.png){ width=100% }

\textit{Abb. 21.1 — Normierte Sprungantworten aller WMAN-Aktuatoren.
Zeitachsen je Aktuator passend skaliert (Mikrosekunden bei IMU bis
Sekunden bei Spindel). Dotted lines markieren $63{,}2\,\%$-Linie und
Zeitkonstante bei PT1-Gliedern. Bei PT2-Gliedern (c, d) ist das
charakteristische Überschwingen von ~5 \% bei $\zeta = 0{,}7$
sichtbar.}

### 21.23a.4 Frequenz-Hierarchie

Die Aktuator-Bandbreiten erstrecken sich über **drei Größen­ordnungen**
(0,3 Hz bei der Spindel bis 159 Hz bei IMU). Diese natürliche Frequenz­trennung
ist die Grundlage der mehrstufigen Reglerkaskade — siehe Kapitel 21.24.

![WMAN-Aktuator-Bandbreiten und Reglerkaskaden](figures/wman_bandwidth_hierarchy.png){ width=100% }

\textit{Abb. 21.2 — Aktuator-Bandbreiten über drei Größen­ordnungen.
Vertikale gestrichelte Linien zeigen die typischen Reglerschleifen­bandbreiten
(2,5 Hz Drohnen-Position bis 250 Hz Achs-Servo). Die 5×-Faustregel zwischen
benachbarten Reglerstufen wird durch die Frequenz­abstände der Aktuatoren
*physikalisch ermöglicht*.}

### 21.23a.5 Wichtige Konsequenzen

**Konsequenz 1 — Saubere Zeitskalentrennung**
Drohnen-Lage (15 Hz) ist 7,5× langsamer als Achs-Servo (32-64 Hz).
Damit ist die Standard-Reglerkaskade *physikalisch begründet* und nicht
willkürlich gewählt. Innere Schleifen erscheinen für äußere als
quasi-statisch. `[Skogestad/Postlethwaite, Multivariable Feedback Control]`

**Konsequenz 2 — Vertikalrotor langsam, Variable-Pitch übernimmt schnelle Kompensation**
Mit $\tau_v = 80$ ms ist die Hauptdrohne *aerodynamisch* nicht in der
Lage, Bearbeitungs­kräfte direkt zu kompensieren — die Drohnen­lage­regelung
ist mit ~15 Hz an die Rotor­dynamik gebunden. Die **Variable-Pitch-
Kompensationsrotoren am Endeffektor** ($\tau_p = 5$ ms,
$f_{BW}$ = 31,8 Hz) sind **Faktor 16 schneller** und übernehmen die
Hochfrequenz­kompensation der Bearbeitungs­kräfte direkt am TCP, bevor
diese die Drohnenlage erreichen. Siehe Subplot (i) im Abbildung 21.1
für den dramatischen Vergleich: Vertikalrotor erreicht 95 % erst nach
240 ms, Variable-Pitch in nur 15 ms.

**Konsequenz 3 — Spindel als Quasi-Konstante**
Mit $\tau_s = 500$ ms erreicht die Spindel die Solldrehzahl in
~2,5 s. Im laufenden Betrieb ist sie effektiv eine Konstante.
Bei Lastwechseln durch Bearbeitungs­kraft­sprünge ist die
Drehzahl­abweichung gering (durch Spindel-Massen­trägheit gepuffert).

**Konsequenz 4 — IMU als schnellster Sensor**
$\tau_i = 1$ ms (159 Hz Bandbreite) macht die IMU zur schnellsten
Sensorquelle. Die Drohnen-Lageregelung kann theoretisch mit dieser
Geschwindigkeit arbeiten — wird aber durch die Vertikalrotor-
Zeitkonstante (80 ms) auf etwa 15 Hz limitiert.

**Konsequenz 5 — Akku-Pufferdynamik beeinflusst Regelung**
Bei einem Lastsprung von 10 kW bricht die Bus-Spannung mit $\tau_b = 10$ ms
um etwa 5 % ein. Das wirkt auf alle DC-versorgten Aktuatoren als
*Versorgungs­spannungs­schwankung*. Die Aktor-Regler müssen diese
Disturbance kompensieren — typisch durch Strom­regelung statt
Spannungs­regelung der Aktuatoren.

⚠ **Zu verifizieren in der Konstruktionsphase:** Alle Werte sind
**Auslegungs­annahmen** auf Basis typischer Industrie­komponenten.
Die finalen Werte ergeben sich aus den konkreten Datenblättern der
gewählten Komponenten und müssen in der Inbetriebnahme­phase
mess­technisch verifiziert werden (Sprung­antworten, Bode-Plots).

## 21.23b Sensorik — Kanonische Übersicht (L3)

Die Sensorik ist das **Spiegelbild der Aktuatorik**: jede Reglerstufe
braucht Sensoren, deren Update-Rate mindestens **5× über der gewünschten
Reglerbandbreite** liegt (Nyquist-Stabilität plus Reserve gegen
Reglerkampf). Die WMAN-Sensorik ist hier kanonisch festgelegt — alle
nachfolgenden Kapitel verweisen hierauf.

### 21.23b.1 Vollständige Sensor-Inventur

| Subsystem | Sensor | $f_s$ [Hz] | Auflösung | Latenz [ms] | Hardware-Klasse |
|---|---|:---:|:---:|:---:|---|
| **Achs-Servo** | Linear-Encoder X/Y/Z | 4.000 | 0,1 µm | 0,25 | Heidenhain LIC 4000 |
| | Counter-Encoder X/Y/Z | 4.000 | 0,1 µm | 0,25 | Heidenhain LIC 4000 |
| | Drehgeber B/C | 4.000 | 0,001° | 0,25 | Heidenhain ROC 7000 absolut |
| | Strom Linearmotor X/Y/Z | 8.000 | 10 mA | 0,125 | Hall in Beckhoff-Servoregler |
| | Spindel-Drehzahl + Strom | 1.000 | 1 rpm / 10 mA | 1 | integriert |
| **Drohne** | IMU 9-DOF (Accel/Gyro/Magn) | 1.000 | 0,01°/s, 1 mg | 1 | Bosch BMI088 oder ADIS16505 |
| | Barometer (Höhe) | 50 | 0,1 Pa = 1 cm | 20 | Bosch BMP581 |
| | GPS RTK (Outdoor) | 10 | 1 cm | 100 | u-blox ZED-F9P, dual-band |
| | Drehzahl Hauptrotoren | 1.000 | 1 rpm | 1 | ESC-Telemetrie |
| | Strom je ESC-Phase | 1.000 | 0,1 A | 1 | ESC integriert |
| | Akku-Bus-Spannung | 1.000 | 10 mV | 1 | Spannungsteiler + ADC |
| | Akku-Strom (Hall) | 1.000 | 0,5 A | 1 | LEM HAS-300 |
| **Externe Pose** | Lasertracker TCP-Position | 200 | 10 µm @ 5 m | 5 | Hexagon Leica AT960 |
| | Lasertracker Drohnen-Pose | 200 | 100 µm @ 5 m | 5 | sekundäre Messung |
| | Stereo-Kamera AprilTag (Drohne) | 60 | 5 mm @ 5 m | 17 | Logitech BRIO 1080p |
| | Stereo-Kamera AprilTag (Roboter) | 30 | 2 mm @ 10 m | 33 | Logitech BRIO 4K |
| **Prozess** | Spindel-Strom (Bearbeitungsproxy) | 1.000 | 10 mA | 1 | Spindelregler integriert |
| | Endeffektor-IMU (lokal am TCP) | 4.000 | 0,1 mg | 0,25 | zweite IMU am Endeffektor |
| **WPT-Drohne** | LPC-Receiver-Spannung | 1.000 | 10 mV | 1 | pro Receiver |
| | LPC-Receiver-Strom | 1.000 | 0,5 A | 1 | pro Receiver |
| | LPC-Receiver-Temperatur | 10 | 0,1 K | 100 | NTC oder PT1000 |
| | LPC-Optische Eingangsleistung | 100 | 10 W | 10 | Photodiode am Receiver-Rand |
| **WPT-Boden** | Strahler-Pointing-Encoder Pan/Tilt | 1.000 | 0,01° | 1 | Hohlwellen-Encoder pro Gimbal |
| | Strahler-Faserlaser-Leistung | 100 | 20 W | 10 | im Faserlaser integriert |
| | Strahler-Temperatur | 10 | 0,1 K | 100 | PT1000 am Lasergehäuse |
| **DED** | Drahtvorschub-Encoder | 1.000 | 10 µm | 1 | Inkremental am Förderrad |
| | Plasma-/Laser-Strom | 1.000 | 0,1 A | 1 | im Druckkopf integriert |
| | Werkstücktemperatur (Pyrometer) | 100 | 5 K | 10 | Optris Pyrometer |
| **Sicherheit** | Lasersicherheits-Lichtschranken | 100 | binär | 10 | um Bodenstation und Drohne |
| | Notaus-Taster | 10 | binär | 100 | verteilt in Anlage |
| | Brand-/Rauchsensor (Diesel) | 10 | binär | 100 | in Bodenstation |

→ **31 Sensorkanäle** in 7 Subsystemen.

### 21.23b.2 Sensor-Bandbreiten-Hierarchie

![WMAN-Sensorik Update-Raten und Reglerschleifen-Zuordnung](figures/wman_sensor_hierarchy.png){ width=100% }

\textit{Abb. 21.3 — Sensor-Update-Raten über vier Größen­ordnungen
(10 Hz Sicherheits­sensoren bis 8 kHz Strom-Hall im Linearmotor).
Vertikale gestrichelte Linien zeigen die Reglerstufen­bandbreiten;
die rote Nyquist-Linie bei 4 kHz kennzeichnet die Sampling-Grenze des
Beckhoff-EtherCAT-Systems (250 µs Zykluszeit).}

### 21.23b.3 Reglerschleifen-Zuordnung der Sensoren

Die Sensorik wird gezielt den verschiedenen Reglerstufen zugeordnet —
jede Stufe hat ihre eigenen Hauptsensoren plus optional sekundäre
Quellen für Sensor­fusion:

![WMAN-Reglerkaskade — Sensor-Zuordnung pro Schleife](figures/wman_sensor_loop_assignment.png){ width=95% }

\textit{Abb. 21.4 — Reglerkaskade mit zugeordneten Sensorquellen.
Sollwerte werden von außen (langsam) nach innen (schnell)
weitergegeben. Pro Reglerstufe sind die wichtigsten Sensoren
aufgeführt.}

| Reglerstufe | Bandbreite | Hauptsensor | Sekundäre Quellen | Sensor-Aggregation |
|---|:---:|---|---|---|
| Drohnen-Position | 2,5 Hz | GPS RTK + Stereo-Kamera | Barometer, Lasertracker (Drohne) | EKF-Fusion |
| Drohnen-Lage | 15 Hz | IMU 9-DOF | Lasertracker, Stereo-Kamera | Komplementärfilter |
| TCP-Pose | 50 Hz | Lasertracker TCP | Endeffektor-IMU | Kalman-Filter |
| Achs-Servo | > 200 Hz | Linear-/Drehgeber | Strom-Hall (Inner Loop) | direkt |
| Innerer Stromregler | > 2 kHz | Strom-Hall (Phase) | – | direkt |

### 21.23b.4 Wichtige Sensor-Fusionsstrategien

**Fusion 1 — Drohnen-Pose (EKF mit IMU + Lasertracker + Stereo-Kamera).**
Der **Lasertracker** liefert hohe Absolutgenauigkeit (100 µm) bei
moderater Rate (200 Hz). Die **IMU** liefert hohe Rate (1 kHz) mit
guter Differential­genauigkeit, aber driftet absolut. Das **Extended
Kalman-Filter** kombiniert beide: IMU als Prediction Model, Lasertracker
als Korrektur — erreicht 100 µm Absolutgenauigkeit bei 1 kHz
effektiver Update-Rate.

**Fusion 2 — TCP-Pose (Lasertracker + Endeffektor-IMU).**
Der **Lasertracker am TCP** liefert 10 µm @ 5 m bei 200 Hz Rate. Die
**lokale IMU am Endeffektor** liefert 4 kHz Beschleunigungs- und
Lagedaten. Fusion: Lasertracker als Absolut­referenz, IMU als
Hochfrequenz­ergänzung — erreicht effektive 4 kHz TCP-Pose-Information.
`[Lasertracker-Kalibrierverfahren — Patentfamilie 6, Kapitel 11.7]`

**Fusion 3 — Bearbeitungs­kraft­schätzung ohne Kraftsensor.**
Eine harte Kraftsensorik am TCP (z.B. ATI Force-Torque-Sensor) ist
mechanisch problematisch (Bandbreite, Steifigkeit). Stattdessen
schätzen wir die Bearbeitungs­kraft *modellbasiert* aus:

- **Spindel-Strom** (proportional zum Drehmoment des Schnitts)
- **Endeffektor-IMU** (Reaktions­beschleunigung)
- **Achs-Servo-Sollkraft** (vom Linearmotor­regler)

Mit einem Disturbance Observer wird die Bearbeitungs­kraft
zurück­geschätzt — Genauigkeit ~0,5 N bei Bandbreiten bis 200 Hz.
Diese Schätzung speist die Vorsteuerung der Variable-Pitch-Kompensations­rotoren
(Kapitel 11.2 — Mehrebenen-Kraftkompensations-Kaskade).

### 21.23b.5 Konsequenzen für die Auslegung

**Konsequenz 1 — Lasertracker als zentrale Referenz**
Bei 200 Hz Update-Rate und 5 ms Latenz ist der Lasertracker schnell
genug für die TCP-Pose-Schleife (50 Hz Bandbreite, 5× Reserve), aber
*zu langsam* für die Achs-Servo-Schleife (> 200 Hz). Daher:
**Lasertracker speist nur die TCP-Pose und Drohnen-Pose, nicht den
Servo-Loop**. Die Achs-Servos arbeiten mit ihren eigenen Encodern
(4 kHz, 0,1 µm).

**Konsequenz 2 — IMU-Latenz limitiert nicht**
Die IMU mit 1 kHz / 1 ms Latenz ist deutlich schneller als die
Drohnen-Lageregelung (15 Hz) — Faktor 67. Damit ist die IMU
*kein* Engpass. Engpass ist die **Vertikalrotor-Zeitkonstante**
($\tau_v = 80$ ms), wie in Kapitel 21.23a.5 gezeigt.

**Konsequenz 3 — Stereo-Kamera als Backup**
Die AprilTag-Stereo-Kamera (60 Hz, 5 mm Genauigkeit) ist als
*Backup* zum Lasertracker konzipiert — falls dieser durch
Sichtlinien­blockade oder Strahl­unterbrechung ausfällt. Die
Genauigkeit ist 50× schlechter als der Lasertracker, aber
ausreichend für Drohnen-Lage (cm-Genauigkeit reicht).

**Konsequenz 4 — Strom-Hall-Sensoren mit 8 kHz**
Der innere Stromregler des Linearmotors arbeitet mit 8 kHz
Sampling-Rate (höher als die 4 kHz des EtherCAT-Loops). Das ist
nötig, weil der Stromregler kaskadiert *unter* dem Servo-Loop
liegt — Faustregel: ≥ 5× schneller. Bei 8 kHz / 250 Hz Servo
haben wir Faktor 32 — komfortabel.

**Konsequenz 5 — Temperatur als Quasi-Statisch**
Alle Temperatur­sensoren (10 Hz) sind effektiv quasi-statisch
für die Regelung. Sie dienen primär der Sicherheit und Drift­korrektur
(thermische Kalibrierung des Lasertrackers, LPC-Wirkungsgrad­korrektur).

⚠ **Zu verifizieren in der Inbetriebnahmephase:**

- Lasertracker-Latenz unter realen Bedingungen (Streulicht, Mehrwege)
- IMU-Drift in der elektromagnetisch lauten Umgebung (DC-Bus 100 V × 310 A)
- Sensorfusion-Konvergenz bei plötzlichen Bewegungs­änderungen
- Fail-Safe-Verhalten bei Einzelsensor­ausfall

## 21.24 Reglerauslegung — zweistufiger Ansatz (L2)

⊳ **Zweistufige Reglerauslegung als Master-Pfad:**

**Stufe Reg-1 — Plant-Modelle (automatisch ableitbar)**

Aus den Massen, Trägheiten und Aktor-Spezifikationen werden die
linearen Plant-Modelle als Übertragungs­funktionen aufgestellt:

- **Achs-Servo:** zweite Ordnung mit PT1-Aktor und Last­trägheit
- **Drohnen-Lage:** Trägheits-Tensor + Motor-Zeitkonstante
- **Drohnen-Position:** Doppelintegrator mit Gravitation
- **WPT-Tracking:** Pointing-Gimbal-Dynamik (aus 9-Gimbal-Demonstrator)

**Stufe Reg-2 — Reglerentwurf (Standardverfahren)**

Pro Schleife wird ein Standardregler ausgelegt:

- **IMC-Tuning** für PT1-/PT2-Strecken
- **Pole-Placement** für Mehrgrößen
- **Kalman-Filter** für Sensorfusion
- **Vorsteuerung** nach Newton-3-Bilanz

**Stufe Reg-3 — Verifikation (automatisch)**

Stabilitätsmargen, Bandbreite, Stör­abweisung gegen *Mindestkriterien*:

| Kriterium | Mindestwert | Begründung |
|---|:---:|---|
| Phasenrand | ≥ 45° | Standard Robustheit |
| Amplitudenrand | ≥ 6 dB | Standard Robustheit |
| Bandbreitenkaskade | ≥ 5 × pro Stufe | Vermeidung Reglerkampf |

⚠ **Nicht automatisierbar:** Modellierungstiefe, Robustheit gegen
unmodellierte Dynamik, MPC-Auslegung, ILC-Trainingsdaten, KI-Regler.
Diese erfordern Engineering-Judgement und werden in der Konstruktions-
und Inbetriebnahme­phase im Detail festgelegt.

## 21.25 Tool-Architektur (Vorschau) (L1)

⊕ **Erweiterung in eigener Sitzung:** Aus diesem Kapitel direkt ableitbar
ist ein **Berechnungstool**:

- **Backend Python** (`wman_design.py`): klassen­basierte Implementierung
  der 22 Stufen, Iterations­schleifen automatisch, Verifikations­checks
  als Assertions
- **Frontend Streamlit** (`app.py`): Slider/Eingabefelder für die
  Prozesseingaben, Live-Update aller abgeleiteten Größen,
  **Sankey-Diagramm** für Energiekette, **Bilanztabelle** für Massen,
  **Tornado-Diagramm** für Sensitivität

→ **Aufwand: 2–3 Arbeitstage**, sobald die Wissensdatei stabil ist.

\newpage

# 22 SPRIND-Antrag — Status, Strategie und kritische Bewertung

## 22.1 Status (Stand 04.05.2026) (L1)

Das Dokument liegt in einer **Arbeitsversion mit ausgefüllten 16 Fragen
des SPRIND-Einreichungsformulars** vor. Die Arbeitsversion wurde im
Frühjahr 2026 entwickelt; die hier dokumentierte kritische Bewertung
erfolgte am 04.05.2026.

⊳ **Strategische Vor-Entscheidungen vor SPRIND-Einreichung:**

1. **Patentanmeldung der zwei bis drei stärksten Familien VOR
   SPRIND-Einreichung** — sichert Prioritätstag und ermöglicht
   offene Diskussion der Inhalte
2. **Anhänge kuratieren statt komplett mitsenden** — die volle
   Wissensdatei (~150 Seiten) ist als Anhang zu viel; stattdessen
   5 fokussierte Dokumente
3. **Dramaturgie schützen** — Holz für Stufe 2 und 3 des
   SPRIND-Prozesses behalten, nicht alles in Stufe 1 zeigen

## 22.2 Antragsformular — Aktueller Wortlaut (L2)

Die folgenden Antworten sind die Arbeitsversion vom Frühjahr 2026.
Sie liegen als separates Dokument `Arbeitsversion_Antragsformular.docx`
vor und werden hier kanonisch dokumentiert für künftige Iterationen.

### 22.2.1 Projektname

> Wireless Manufacturing (WMAN)

### 22.2.2 Frage 0 — Kerngedanke (max. 800 Zeichen)

> Heute entsteht Wertschöpfung meist nur dort, wo große Fabrikhallen,
> riesige Maschinen, Energie, Transport, Personal und Infrastruktur
> bereits vorhanden sind. Deshalb passiert das, was gebaut, repariert,
> ermöglicht oder verändert werden müsste, meist nicht dort, wo es
> gebraucht wird, sondern dort, wo die Voraussetzungen schon bestehen.
> WMAN wird dieses Prinzip umkehren. Damit verschiebt sich die Logik
> der Wertschöpfung grundlegend: Nicht mehr der vorbereitete Ort
> bestimmt, was möglich ist, sondern der Bedarf. Was heute von Fabriken,
> Transportwegen und Lieferketten abhängt, könnte morgen direkt dort
> entstehen, wo es gebraucht wird! Die langfristige Vision dahinter ist
> einfach: Was gebraucht wird, kann direkt und sofort dort entstehen,
> wo es gebraucht wird.

### 22.2.3 Frage 1 — Herausforderung und Ziel (max. 1.500 Zeichen)

> Die größte Grenze heutiger Wertschöpfung ist ihre Abhängigkeit von
> vorbereiteten Orten. Wo riesige Fabrikhallen, große Maschinen, Strom,
> Fachpersonal, Lkw, Schiffe, Straßen, Häfen, Flughäfen und Hilfssysteme
> wie Kräne oder Gerüste fehlen, endet bis heute meist die Fähigkeit zu
> bauen, zu reparieren, zu helfen oder präzise zu verändern. Deshalb
> findet Wertschöpfung in der Regel nicht dort statt, wo sie gebraucht
> wird, sondern dort, wo die Voraussetzungen schon vorhanden sind. Das
> macht sie langsam, teuer, schlecht skalierbar, verwundbar,
> umweltschädlich und ungleich verteilt. Es bedeutet auch, dass Hilfe,
> Reparatur, Aufbau und Dinge oft genau dort ausbleiben, wo sie am
> dringendsten gebraucht werden. Den ersten Schritt aus diesem Muster
> haben wir bereits bewiesen: Wertschöpfung kann mobil sein – sie
> braucht keine Fabrik. Auf dieser Basis haben wir vier offene
> Kernfragen identifiziert, deren Lösung das Prinzip vollständig
> umkehren kann: Wie übt ein fliegendes System präzise Kräfte aus?
> Wie positioniert es seinen Wirkpunkt präzise? Wie arbeitet es
> dauerhaft? Und wie versorgt es sich autonom mit Material? Die
> Umkehrung dieses Prinzips ist unser Ziel. In diesem Antrag zeigen
> wir die Antworten auf diese Fragen, das System zu ihrer Lösung und
> die Roadmap zur Umsetzung.

### 22.2.4 Frage 2 — Technologie/Methode (max. 1.500 Zeichen)

> WMAN ist eine fliegende Plattformlösung für mobile Wertschöpfung.
> Sie wird zunächst im Flug Metall drucken und abtragen sowie Bauteile
> messen – alles mit industrieller Genauigkeit. Sie ist damit die
> Grundlage für die Vision der absolut mobilen luftbasierten
> Wertschöpfung in großen Schwärmen kleiner Fertigungseinheiten, da
> sie vier wesentliche bisher unbeantwortete Kernfragen in einem System
> beantwortet: Wie übt ein fliegendes System präzise Kräfte aus? Wie
> positioniert es seinen Wirkpunkt präzise? Wie arbeitet es dauerhaft?
> Und wie versorgt es sich autonom mit Material? Nach unserem
> Kenntnisstand ist das der erste systematische Lösungsansatz für
> fliegende Präzision. WMAN verbindet eine Präzisionskinematik, ein
> fliegendes Trägersystem, eine dauerhafte Energieversorgung und eine
> autonome Materialversorgung ohne klassische Infrastruktur. Der
> Ursprung dieser Entwicklung liegt im EXIST-Forschungstransfer vor
> zehn Jahren. Daraus sind mobile bodengebundene selbstfahrende
> Präzisionsroboter entstanden, die erste Stufe von mobiler
> Wertschöpfung, die seit Jahren industriell im Einsatz sind. Die
> Kernelemente der neuen fliegenden Plattform wurden entweder
> industriell validiert, im Labor demonstriert oder in Simulationen
> abgesichert. Das WMAN-System ist zum Patent angemeldet. Den ersten
> Paradigmenwechsel haben wir bereits bewiesen: Präzise Wertschöpfung
> kann mobil sein. Der nächste große Schritt: Präzise Wertschöpfung
> wird vom Boden und Infrastruktur gelöst.

### 22.2.5 Frage 3 — USP (max. 1.500 Zeichen)

> Der USP von Wireless Manufacturing ist eine neue Fähigkeit: präzise
> Wertschöpfung direkt am Bedarf, ohne Boden, Fabrik und klassische
> Infrastruktur als Voraussetzung. Was heute an vorbereitete Orte,
> Transportwege und Lieferketten gebunden ist, wird direkt dort
> möglich werden, wo gebaut, repariert, geholfen oder präzise
> verändert werden muss. Wir beginnen aber nicht mit einer Idee auf
> dem Reißbrett, sondern mit einer seit Jahren industriell validierten
> mobilen Präzisionsbasis. Aus dem EXIST-Forschungstransfer vor rund
> zehn Jahren sind mobile bodengebundene robotische Präzisionssysteme
> entstanden, die im realen Einsatz an produktionskritischen
> Werkstücken im siebenstelligen Investitionsbereich arbeiten. Auf
> dieser Basis haben wir gezielt eine erweiterte Lösungsarchitektur
> entwickelt, die mobile Präzision in ein fliegendes System überführt.
> Dafür verbinden wir mobile Präzisionskinematik, fliegendes
> Trägersystem, mathematische und regelungstechnische Methoden,
> Softwarearchitektur sowie autonome Energie- und Materialversorgung.
> Kernelemente wurden im Labor demonstriert, in Simulationen
> abgesichert und das Gesamtsystem zum Patent angemeldet. Genau diese
> Verbindung aus bewiesener Basis, gezielter Weiterentwicklung und
> neuer Systemarchitektur macht WMAN einzigartig.

### 22.2.6 Frage 4 — Machbarkeitsnachweis (max. 1.500 Zeichen)

> Die Machbarkeit von Wireless Manufacturing stützt sich auf drei
> Ebenen. Erstens auf eine bereits industriell validierte erste Stufe
> mobiler Wertschöpfung: mobile bodengebundene robotische
> Präzisionssysteme für Materialabtrag und Materialaufbau, die seit
> Jahren im realen Einsatz stehen. Dies ist der Paradigmenwechsel von
> „Bauteil muss zur großen Maschine" zu „Mobile kleine Maschinen
> kommen zum Bauteil". Damit sind zentrale Grundlagen wie
> Präzisionskinematik, Regelung, Prozesswissen sowie die Bearbeitung
> realer Bauteile außerhalb klassischer Fabrikumgebungen praktisch
> nachgewiesen. Zweitens auf verifizierte Teilaspekte der fliegenden
> Plattform: einzelne Kernelemente wurden im Labor demonstriert,
> weitere in Simulationen untersucht und abgesichert. Dazu gehört
> insbesondere, dass die Physik und erreichbare Genauigkeit des
> Fräsens und Druckens während des Flugs unter definierten
> Randbedingungen in Simulationen nachgewiesen wurden. Drittens auf
> Nachweise der Einzeltechnologien, insbesondere der drahtlosen
> Energieübertragung, deren zentrale Teilfunktionen bereits Stand der
> Technik sind. Diese Nachweise machen den Ansatz sehr plausibel,
> ersetzen aber nicht den hochriskanten Schritt zur praktischen
> Realisierung des fliegenden Gesamtsystems. Genau darin liegt die
> Entwicklungsaufgabe dieses Vorhabens.

### 22.2.7 Frage 5 — Meilensteine, Arbeitspakete, Kosten (max. 1.500 Zeichen)

> Am Ende des Projekts steht ein autonom gefertigtes Brückenmonument
> in Berlin mit drei Metern Länge und einem Meter Breite: die erste
> von Fluggeräten erschaffene Metallstruktur der Welt. Gedruckt und
> gefräst von einer fliegenden Plattform gesteuert durch KI.
> Metallfertigung, erstmals vollständig gelöst von stationärer
> Infrastruktur. Fünf Phasen führen dorthin.
>
> Phase 1 (6 Mo, 500 k€): Detaillierte Auskonstruktion und simulative
> Validierung des Komplettsystems. Erste KI-Module für
> Trajektorienplanung und adaptive Regelung. Gate: System validiert,
> Bestellfreigabe erteilt.
>
> Phase 2 (9 Mo, 1.200 k€): Paralleler Aufbau der Teilsysteme:
> Flugplattform, Präzisionskinematik, WPT-Prüfstand, Tracking.
> KI-Regler mit realen Messdaten trainiert. Gate: Spezifikation
> erfüllt, Simulation und Messung konsistent.
>
> Phase 3 (7 Mo, 700 k€): Integration zum Gesamtsystem, zunächst
> kabelgebunden, dann WPT. Erste Fräs- und Druckversuche. Digital
> Twin entsteht. Gate: TCP-Präzision im Flug, erste Prozessversuche
> erfolgreich.
>
> Phase 4 (9 Mo, 1.000 k€): Größere Strukturen unter
> Laborbedingungen. WPT-Vollleistung. Werkstoffprüfung nach EN-Norm.
> Gate: Reproduzierbare Qualität nachgewiesen.
>
> Phase 5 (9 Mo, 850 k€): Demonstrationsbrücke unter
> Laborbedingungen, Aufbau in Berlin. Gate: Technologiereife
> öffentlich demonstriert.
>
> Gesamtkosten: 4.250 k€, 40 Monate.

### 22.2.8 Frage 6 — Bisherige Finanzierung (max. 1.500 Zeichen)

> Picum ist eine Ausgründung aus der Leibniz Universität Hannover
> (2017). Die Initialfinanzierung erfolgte über den
> EXIST-Forschungstransfer (2015). In den Folgejahren wurde das
> Unternehmen durch Eigenkapital strategischer und institutioneller
> Investoren sowie durch Umsätze weiterentwickelt. Unsere bestehende
> Plattform mobiler Präzisionssysteme ist für ihren Zielmarkt
> ausentwickelt und grundsätzlich bankfähig skalierbar. Wireless
> Manufacturing ist jedoch eine andere Finanzierungsaufgabe. Es geht
> um ein capability-first-Vorhaben: Mehrere offene Kernfragen müssen
> gleichzeitig gelöst und in einem neuen Gesamtsystem praktisch
> validiert werden. Schon ihre Beantwortung kann erste Märkte und
> Spin-offs eröffnen. Der breite Markteintritt des vollständig
> realisierten Systems liegt für die meisten klassischen
> VC-Investoren jedoch zu weit in der Zukunft und ist technologisch
> zu riskant. Für Banken fehlt die Besicherbarkeit. Standardprogramme
> wie ZIM, KMU-innovativ oder EU-Forschung könnten einzelne
> Teilbausteine unterstützen, sind für das Gesamtvorhaben zu
> fragmentiert oder in ihrer Logik nicht passend. Hinzu kommen
> erhebliche Eigenmittelanforderungen, Vorfinanzierungspflichten
> sowie relevante Material- und Systemkosten. Wireless Manufacturing
> liegt damit genau in der Lücke zwischen industriell bewiesener
> Basis und einer noch nicht klassisch finanzierbaren
> Sprunginnovation.

### 22.2.9 Frage 7 — Erfolgsdefinition (max. 1.500 Zeichen)

> Wir erleben beim Schreiben dieser Zeilen gerade eine Situation, die
> uns an den EXIST-Forschungstransfer erinnert. Deshalb wissen wir
> sehr genau, welche Erfolge in solchen Vorhaben entscheidend sind
> für Team und Projekt. Die ersten sind technischer Natur: Etwas
> funktioniert wirklich, obwohl viele es nicht für möglich halten.
> Die zweiten sind wirtschaftlich: Die neue Fähigkeit schafft einen
> so klaren Nutzen, dass daraus reale Nachfrage entsteht. Erfolge
> sind emotional sehr wichtig — sie müssen in hoher Frequenz kommen
> und daher kleinschrittig definiert werden.
>
> Während der Durchführung ist das Projekt erfolgreich, wenn Stück
> für Stück die offenen Kernfragen fliegender Präzisionsfertigung
> praktisch validiert werden: Kraftausübung, Positionierung,
> Energieversorgung ohne feste Infrastruktur und autonome
> Materialversorgung. In kleinen, klar definierten Schritten, die
> gefeiert werden. Nicht theoretisch, sondern messbar und
> reproduzierbar.
>
> Nach Abschluss ist das Projekt erfolgreich, wenn ein sichtbarer
> Beweis vorliegt, der neue reale Möglichkeiten und Märkte öffnet.
> Wir sind überzeugt, dass ein Brückenmonument in Berlin dieser
> Moment sein wird — ein öffentlicher Beweis, dass fliegende
> Präzisionsfertigung möglich ist.

### 22.2.10 Frage 8 — Herausforderungen und Risiken (max. 1.500 Zeichen)

> Das Projekt ist höchst anspruchsvoll und risikobehaftet. Eine
> Vielzahl konkreter technischer Risiken wird im Risikoregister
> (Anhang) mit Auswirkung und Gegenmaßnahme einzeln behandelt. Nach
> 20 Jahren Entwicklungserfahrung und 11 Jahren nach unserem
> EXIST-Start wissen wir aber: Die größten Verzögerungen in solchen
> Projekten kommen selten aus den dokumentierten Risiken. Sie kommen
> aus den „unbekannten Unbekannten" — Problemen, die am Anfang nicht
> sichtbar sind und erst durch den realen Aufbau auftauchen. Meist
> sind es Banalitäten — ein Kabel, das versagt, ein Lieferant, der
> nicht rechtzeitig liefert, eine Schnittstelle, die anders reagiert
> als spezifiziert — die mehr Zeit kosten als technisch komplexe
> Hürden. Gegen sie hilft keine Risikomatrix, sondern robuste
> Strukturen: erfahrenes Team, Stage Gates mit Ausstiegsoptionen,
> modulare Architektur, enge Taktung von Simulation und Realversuch,
> offene Kommunikation mit Kapitalgebern. Große Risiken für die
> Marktfähigkeit sind die regulatorischen: Flugzulassung,
> Lasersicherheit und Bauteilzertifizierung. Diese Themen werden
> gegen Projektende zum Engpass — wenn man sie dann erst angeht.
> Deshalb holen wir die Berater früh an Bord: LZH, TÜV und MPA
> begleiten uns von Anfang an.

### 22.2.11 Frage 9 — Wie wird's heute gemacht (max. 1.500 Zeichen)

> Fertigung mit Drohnen wird bisher unseres Wissens ausschließlich
> als additive Fertigung leichter Materialien (Kunststoff,
> Zementschaum) im Forschungskontext umgesetzt. Der international
> sichtbarste Stand stammt aus der von Prof. Dr. Mirko Kovač
> geprägten Forschungslinie. Die Nature-Publikation von 2022 hat
> gezeigt, dass additive Fertigung mit autonomen Flugrobotern
> grundsätzlich möglich ist; sie entstand in einem starken
> akademischen Umfeld mit Imperial College London, Empa, UCL, Bath,
> Penn, Queen Mary und TUM. Das Science-Robotics-Framework von 2025
> benennt Energieversorgung, Nutzlast und Präzision selbst als
> zentrale ungelöste Hürden.
>
> Warum ist diese Praxis bisher nicht so erfolgreich? Unsere
> Interpretation ist, dass der Engpass nicht in der Idee fliegender
> Fertigung liegt, sondern in der Präzision. Der Schritt von
> Laborfertigung leichter Materialien zu industriell brauchbarer
> Metallpräzision verlangt ein seltenes Bündel aus
> Werkzeugmaschinenbau, Metrologie, mathematischer Kompensation,
> hochpräziser Prozessführung sowie Kompetenz für mobile Präzision
> unter schwierigen Randbedingungen. Hinzu kommt, dass die
> experimentelle Validierung auf diesem Niveau teuer und
> hardwareintensiv ist. Möglich ist außerdem, dass sich schlicht
> niemand getraut hat, diese Entwicklungslinie industriell anzugehen
> und die nötigen Mittel dafür aufzubringen.

### 22.2.12 Frage 10 — Wettbewerb (max. 1.500 Zeichen)

> Die direkteste Vergleichsgruppe sind Forschungsteams, die an frei
> fliegender Fertigung arbeiten. Das ist vor allem die von Prof. Dr.
> Mirko Kovač geprägte Linie mit einem Konsortium aus Imperial
> College London, Empa, UCL, Bath, Penn, Queen Mary und TUM; in der
> späteren Science-Robotics-Linie kommt u. a. EPFL hinzu. Aerial-AM
> extrudiert leichte Materialien (Kunststoff, Zementschaum) aus dem
> Flug. Ähnlichkeit: die Grundidee fliegender Fertigung. Unterschied:
> leichte Materialien mit geringen Kräften und Millimetergenauigkeit
> versus Metall mit höheren Kräften und industrieller Präzision.
>
> Eine zweite Forschungslinie ist die Gruppe von Prof. George
> Nikolakopoulos (Luleå University) mit aerial 3D printing in Schaum
> und chunk-basierter Multi-UAV-Koordination. Hinzu kommen diskrete
> Ansätze wie LLM-Drone aus Carnegie Mellon, bei denen Drohnen
> magnetische Bausteine platzieren. Einen anderen Weg geht die ETH
> Zürich: Flugroboter docken per Saugnapf an Fassaden an und üben
> Kräfte bis 150 N aus. Aus unserer Erfahrung mit mobiler Fertigung
> halten wir mechanisches Andocken für keinen zukunftsfähigen Weg —
> konstruktiv aufwendig, einschränkend in Bauteilgeometrie und
> Zugänglichkeit. Freies Schweben ist die schwerere, aber die
> richtige Lösung. Uns ist kein Unternehmen und keine
> Forschungsgruppe bekannt, die frei fliegende Metallfertigung mit
> industrieller Präzision systematisch verfolgt.

### 22.2.13 Frage 11 — Vision bei voller Realisierung (max. 800 Zeichen)

> Das Brückenmonument in Berlin war der sichtbare Beginn und Beweis.
> Nach vollständiger Realisierung wäre Wertschöpfung nicht mehr an
> Fabriken, Lieferketten und Orte gebunden. Was heute nur dort
> möglich ist, wo der ganze Apparat bereits vorhanden ist, entstünde
> direkt am Bedarf — beim Bauen, Reparieren, Helfen und präzisen
> Verändern. Diese Logik wäre zuerst in der Luft realisiert und würde
> von dort aufs Meer, in den Orbit, auf den Mond und auf den Mars
> reichen. Langfristig wäre WMAN der erste Schritt zu verteilten
> Schwärmen kleinster Fertigungseinheiten. Herstellungskapazität wäre
> per Paket versendbar: Modulare Schwärme erzeugen vor Ort kleine wie
> große Bauteile. Was gebraucht wird, entsteht dort, wo es gebraucht
> wird.

### 22.2.14 Frage 12 — Team (max. 800 Zeichen)

> Wir sind ein eingespieltes interdisziplinäres Team aus
> Wissenschaftlern, Ingenieuren und Praktikern mit Kompetenzen in
> Präzisions-Werkzeugmaschinenbau, Robotik, Regelungstechnik,
> Werkstoffkunde, Schwingungsdynamik und Softwarearchitektur. Gründer
> und Schlüsselpersonen bringen Jahrzehnte Entwicklungs- und
> Unternehmenserfahrung mit. Picum ist seit 2017 krisengeprüft:
> Corona, Konjunkturzyklen, Lieferkettenbrüche und Markteintritt sind
> bestanden. Die Gruppe hält Patente, wurde wissenschaftlich und
> unternehmerisch mehrfach ausgezeichnet und kooperiert mit mehreren
> Forschungseinrichtungen. Wir benötigen Berater-Kapazitäten in
> drahtloser Leistungselektronik, optischer Auslegung sowie
> Sicherheit und Zertifizierung. Das Budget ist im Finanzplan
> eingeplant, Teamdetails im Anhang.

### 22.2.15 Frage 13 — Wie SPRIND helfen kann (max. 800 Zeichen)

> SPRIND kann an mehreren Stellen jenseits der Finanzierung wirken.
> Erstens bei den regulatorischen Hürden: Flugzulassung,
> Lasersicherheit und Bauteilzertifizierung entscheiden über Erfolg
> und Tempo. Ein früher Zugang zu Behörden und Normungsgremien wäre
> sehr wertvoll. Zweitens bei Kooperationen: Kontakte in die Raumfahrt
> (ESA, DLR), zu Fraunhofer-Instituten sowie zu Erstanwendern
> beschleunigen die Validierung. Drittens beim Sparring: Der
> Austausch mit anderen SPRIND-Projekten und dem Tech-Team hilft,
> Sackgassen früh zu erkennen. Viertens bei der Öffentlichkeitsarbeit:
> Die Reichweite des SPRIND-Ökosystems öffnet Türen zu Medien,
> Politik und Talenten. Fünftens als Signal für private
> Anschlussfinanzierer, was weitere Kapitalrunden erheblich
> erleichtert.

## 22.3 Kritische Bewertung der Arbeitsversion (L3)

⊳ **Bewertungs-Methodik:** Die folgende Bewertung erfolgte als
"Kalter-Gutachter-Test" — Versuch der Distanz, als ob ein
SPRIND-Gutachter den Antrag ohne Kontext zur Wissensdatei zum ersten
Mal liest. Diese Methodik kann nicht perfekt sein (Kontextwissen lässt
sich nicht vollständig ausblenden), liefert aber strukturierte
Hinweise auf Schwachstellen, die in einer Stufe-1-Bewertung kritisch
würden.

### 22.3.1 Stark positive Reaktionen

⊕ **Frage 3 — USP:** Verbindung "mobile Bodensysteme TRL-9 + Übergang
zu fliegender Plattform + Patentanmeldung" ist überzeugend.
"Produktionskritische Werkstücke im siebenstelligen
Investitionsbereich" ist ein konkreter Glaubwürdigkeitsanker.

⊕ **Frage 4 — Proof of Concept:** Drei-Ebenen-Argumentation
(industriell validierte Erststufe + verifizierte Teilaspekte +
Stand-der-Technik der WPT) ist methodisch klar.

⊕ **Frage 9 — Wie wird's heute gemacht:** Sehr stark. Konkrete Namen
(Kovač, Imperial College, Empa, Penn, TUM), konkrete Publikationen
(Nature 2022, Science Robotics 2025), klare Differenzierung. Gutachter
wird denken: "Die haben die Literatur gelesen."

⊕ **Frage 10 — Wettbewerb:** Konsistent stark. ETH-Zürich-Andock-
Lösung als Gegenposition zu nennen ist klug. "Andocken halten wir für
keinen zukunftsfähigen Weg" — eine Position, kein Hedging.

⊕ **Frage 11 — Vision:** Mutig. "Luft, Meer, Orbit, Mond, Mars" —
SPRIND will groß. Eher Pluspunkt.

### 22.3.2 Bedenken und kritische Reaktionen

⚠ **Frage 0 — Hauptidee:** Im Text wird **nicht klar, dass es um
Metall, Drohnen und Fräsen geht**. Erst Frage 2 wird konkret. Frage 0
ist oft die einzige Frage, die der Chef-Bewerter in 30 Sekunden liest.
Risiko: Ein konkreter Satz fehlt.

⚠ **Frage 1 — Herausforderung:** Anfang ist abstrakt ("Wo riesige
Fabrikhallen, große Maschinen..."). Liest sich wie Manifest. Konkreter
Anwendungsfall (DB Netz, Brückenmonument, Reparatur in-situ) taucht
nicht auf — vergebene Chance auf Erdung.

⚠ **Frage 5 — Meilensteine/Finanzplan:** **Riskanteste Stelle.** 4,25 M€
über 40 Monate für Drohnen-Bearbeitungssystem mit Laser-WPT-
Bodenstation, fünf Phasen, Brückenmonument am Reichstag — finanziell
ambitioniert. 4,25 M€ / 40 Monate = ~106 k€/Monat deckt vielleicht
6-8 FTE plus Hardware. Phase 4+5 mit zusammen 1,85 M€ ist für
3-Meter-Metallmonument knapp und für 210-kW-Bodenstation alleine schon
ambitioniert. Gutachter wird fragen: "Realistisch oder 'wir nehmen was
wir kriegen können'?"

⚠ **Frage 6 — Alternative Finanzierung:** Inhaltlich richtig
argumentiert, aber Argumentation könnte schärfer sein. "Schon ihre
Beantwortung kann erste Märkte und Spin-offs eröffnen" ist starkes
Argument, wird aber nur halb ausgespielt. Welche Märkte? Welche
Spin-offs? Hier könnte konkreter werden.

⚠ **Frage 8 — Risiken:** "Unbekannte Unbekannte"-Argumentation ist
ehrlich und reif. Aber spezifische Risiken sind sehr knapp: nur
Flugzulassung, Lasersicherheit, Bauteilzertifizierung. Was ist mit
WPT-Pointing-Risiko bei 43 Strahlern? Augensicherheit bei Tracking-
Verlust? Latenz der Sensorfusion? Diese technischen Risiken werden
nicht erwähnt. Technisch versierter Gutachter könnte aufhorchen.

⚠ **Frage 12 — Team:** **Schwächste Antwort im ganzen Dokument.** 800
Zeichen werden nicht genutzt. "Eingespieltes interdisziplinäres Team"
und "Gründer und Schlüsselpersonen" — aber **keine Namen**. Bei Frage
12 will Gutachter Namen sehen. Wer ist Was (Doktor, EXIST-Gründer, 11
Jahre Picum-CEO)? Wer sind die Schlüsselpersonen? Wer ist der CTO der
bestehenden Picum-Systeme? Glaubwürdigkeitsanker fehlen.

⚠ **Frage 13 — SPRIND-Unterstützung:** Lang aber nicht falsch. Fünf
Punkte, alle plausibel. Liest sich aber etwas wie "Wir nehmen alles,
was ihr habt". Schärfer wäre: zwei oder drei klare Prioritäten.

### 22.3.3 Strukturelle Auffälligkeiten

⊳ **Anhang-Strategie kritisch:** In Antworten steht mehrfach
"...befinden sich im Anhang". Wenn Anhang die volle Wissensdatei +
Patentschrift + Risikoregister + Team-CVs + Finanzplan ist, ist das
"too much" für Stufe 1. **Empfehlung:** Anhänge auf 5 fokussierte
Dokumente kuratieren:

1. Patentschrift (sobald angemeldet)
2. 5-10 Seiten technisches Highlight (kondensiert aus Wissensdatei)
3. Detaillierter Arbeitsplan + Finanzplan
4. Risikoregister
5. Team-CVs

⊳ **"Wir-haben-schon-bewiesen"-Sätze ohne Beweis:** Picum-Bodensysteme
werden mehrfach erwähnt, aber nirgends mit Hardware-Bildern,
Kundennamen oder konkreten Genauigkeitsangaben. Risiko: Gutachter
liest das als "Marketing-Sprech". An einer Stelle sollte ein konkreter
Datenpunkt stehen wie "BART erreicht 30 µm Genauigkeit beim mobilen
Fräsen, eingesetzt seit 2019 bei Werkzeugbauern wie [Name]".

### 22.3.4 Gesamturteil — Kalter-Gutachter-Test

> Substanzielles Sprunginnovations-Projekt mit echtem Disruptions-
> Potenzial. Die Kombination aus industriell validierter Bodenplattform
> (Picum) und ambitionierter Erweiterung in fliegende Metallfertigung
> ist außergewöhnlich. Wettbewerbsanalyse stark, Vision stark,
> methodisch nachvollziehbar.
>
> **Empfehlung: weiter prüfen mit folgenden Rückfragen:**
>
> 1. Konkrete Glaubwürdigkeitsanker für Picum-TRL-9-Behauptung
>    (Kunden, Genauigkeitsangaben, Investitionsvolumen)
> 2. Realismus des Finanzplans 4,25 M€ / 40 Monate für
>    Drohnen-Bearbeitungssystem mit 210-kW-WPT-Bodenstation und
>    Brückenmonument-Demonstration
> 3. Team — Schlüsselpersonen mit Namen, CVs, bisherigen Erfolgen
> 4. Technisches Risikoregister jenseits regulatorischer Themen
>    (insbesondere WPT-Pointing-Stabilität, Augensicherheit,
>    Sensorfusion-Latenz)
>
> **Bei zufriedenstellenden Antworten: starke Empfehlung für
> Validierungsauftrag.**

→ **Das ist eine "kommt weiter"-Bewertung.** Antrag wird
voraussichtlich in nächste Stufe gelangen — vielleicht nicht mit
Begeisterung in der ersten Lesung, aber mit Interesse für eine zweite.
Substanz ist da.

## 22.4 Konkrete Verbesserungs-Empfehlungen für Iteration 2 (L2)

Wenn vor Einreichung noch eine Iteration möglich ist, fünf
priorisierte Schärfungen:

⊳ **Schärfung 1 — Frage 0 erden:** Ein Satz in der Mitte, der
konkret sagt was WMAN macht: *"Konkret: Eine fliegende Plattform
fräst und druckt Metall direkt am Bauteil — ohne Fabrikhalle, ohne
Aufspannung, ohne Lieferkette."* Dann kann der Rest abstrakter
bleiben.

⊳ **Schärfung 2 — Frage 1 mit konkreter Anwendung erden:** Ein Satz
zur DB-Netz-Weichenreparatur als konkretes Beispiel: *"Konkret: Eine
zerschlissene Schienenweiche kann heute nicht im eingebauten Zustand
auf Mikrometer genau nachgearbeitet werden — sie muss ausgebaut,
transportiert, repariert, zurücktransportiert, eingebaut werden. Das
kostet Tage Sperrung und Millionen Euro."*

⊳ **Schärfung 3 — Frage 5 absichern oder kalibrieren:** Entweder
Budget realistischer machen oder klarer begründen, warum 4,25 M€
reichen. Aufschlüsselung: *"davon 2,1 M€ Hardware, 1,8 M€ Personal,
0,4 M€ externe Validierung; Bauteile von Bestandslieferanten,
Kinematik adaptiert aus bestehender Picum-Plattform, Bodenstation
modular skalierbar."*

⊳ **Schärfung 4 — Frage 12 mit Namen füllen:** 800 Zeichen nutzen.
Was als CEO/Erfinder, Schlüssel-Ingenieur, wissenschaftlicher Beirat
(LZH? TÜV?), Industrie-Referenz. Glaubwürdigkeitsanker für Stufe 1.

⊳ **Schärfung 5 — Anhänge auf 5 kuratierte Dokumente reduzieren:**
Wissensdatei in voller Länge ist definitiv zu viel. Stattdessen:
Patentschrift + 5-10-Seiten-Technisches-Highlight + Arbeitsplan +
Risikoregister + Team-CVs.

## 22.5 Patent-Strategie vor SPRIND-Einreichung (L1)

⊳ **Strategische Reihenfolge:**

1. **Patentanmeldung der drei stärksten Familien** beim Patentanwalt
   beauftragen — sichert Prioritätstag
2. **SPRIND-Antrag iterieren** mit den fünf Schärfungen oben
3. **Anhänge kuratieren** auf 5 fokussierte Dokumente
4. **Demonstrator-Status prüfen** — falls bis Einreichung filmbar,
   Video als sechster Anhang
5. **Einreichen** mit Patent-Anmeldenummern als Referenz

⊳ **Welche Patentfamilien zuerst?**

Empfehlung zur Diskussion mit Patentanwalt:

1. **Familie 1 — Mehrebenen-Kraftkompensations-Kaskade** (Aspekt A
   Architektur, Aspekt B Differentieller Trägheitskompensator) —
   Kernerfindung, ohne die WMAN nicht funktioniert
2. **Familie 2 — DC-Resonanz-Prozessauslegung Fräsen** — eigenständig
   wertvoll, auch ohne Drohnenkontext
3. **Familie 4 — WPT mit fail-safe Strahldivergenz und modularer
   Lastfolgeregelung** — schützt die Energieversorgung

Die anderen Familien (3 Regelung, 5 Versorgungsdrohne, 6 Lasertracker-
Kalibrierverfahren, 7 Mobile WMAN-Bodenstation) können später
nachgezogen werden — weniger zeitkritisch, weil entweder
Implementierungsdetails (3, 5) oder anwendungsorientiert (6, 7).

## 22.6 Patent-Briefing-Dokument für Patentanwalt (L2)

⊳ **Status:** Erstes formales Briefing-Dokument für Patentanwalt Jan
in LaTeX gesetzt am 04.05.2026. Begleitmaterial zur Mail mit
Termin-Anfrage. Alle Patentfamilien werden zunächst gleich priorisiert;
endgültige Reihenfolge nach dem Strategie-Termin.

### 22.6.1 Acht patentrelevante Komponenten

Die WMAN-Erfindungen sind in **acht Komponenten und Methoden**
strukturiert, die im Briefing-Dokument einzeln mit ihren
patentrelevanten Aspekten dargestellt sind:

| Nr. | Komponente / Methode | Bezugszeichen im Bild | Patentfamilie |
|:---:|---|:---:|:---:|
| 1 | Hauptdrohne mit integrierter Bearbeitungs­kinematik | 1 | 1 |
| 2 | Versorgungsdrohne mit teleskopierbarem Anbindungs­rüssel | 2 | 5 |
| 3 | Distribuierte WPT-Strahler-Module am Boden | 3 | 4 |
| 4 | Lasertracker als externe Pose-Referenz | 4 | 6 |
| 5 | WPT-Empfänger auf Drohnen-Unterseite | 5 | 4 |
| 6 | Methode zur Kraftvorsteuerung | nicht im Bild | 1 (weiterer Aspekt) |
| 7 | Methode zur DC-Prozess­auslegung | nicht im Bild | 2 |
| 8 | Methode zur Störkompensation (DOB + Aktuator-Kaskade) | nicht im Bild | 3 |
| 9 | Methode zur Schwarm-Steuerung | nicht im Bild | 8 |

### 22.6.2 Kanonische Spec der Patent-Aspekte

Die folgenden Aspekte sind im Briefing-Dokument einzeln als
Patentboxen formuliert. Sie sind hier in Stichpunkten zusammengefasst,
damit künftige Sitzungen den Stand jederzeit referenzieren können:

**Patentfamilie 1 — Mehrebenen-Kraftkompensations-Kaskade
(Hauptdrohne, Komponente 1):**

- Rekursive Counter-Massen-Kette mit $m_{c,X} = m_X + m_Y + m_{cY} + m_Z + m_{cZ}$ — Newton-3-Reaktionskräfte am Drohnenrahmen verschwinden, Schwerpunkt der Drohne bleibt konstant
- Kraftlinien-Spec: Kraftlinien der bewegten Massen verlaufen so, dass sie keinerlei innere Störmomente auf die Drohne ausüben (Funktionsprinzip, nicht numerische Toleranz)
- Variable-Pitch-Kompensations­rotoren nahe des Endeffektors mit $\tau_p \approx 5$ ms / $f_{BW} \approx 32$ Hz; Platzierung an der Welle der letzten Rotationsachse
- Differentieller Trägheits­kompensator (optional): Counter-Masse in zwei Teilpakete mit $s(q) = -q$ und $d(q) = \sqrt{2(q_\text{max}^2 - q^2)}$, elliptische Kopplungs­beziehung $d^2 + 2q^2 = d_0^2$

**Patentfamilie 5 — Versorgungsdrohne (Komponente 2):**

- Geometrie und Kinematik des teleskopierbaren Rüssels
- Übergabe-Mechanismus für Schweißdraht im Flug
- Lagestabile Anbindung zwischen zwei autonom fliegenden Plattformen
- Umgehung des Downwash der Hauptrotoren (einfachere und stabilere Regelung)
- Verfahren zur Materialübergabe als Sequenz (Anflug entfernt vom Downwash → Teleskop ausfahren → Docken in Trichter mit optischen Markern → Klemmen → Teleskop einfahren → Drahtförderung → Abdocken)

**Patentfamilie 4 — Distribuierte WPT-Architektur (Komponenten 3 und 5):**

- Distribuierte Strahler-Architektur statt einzelner Hochleistungs­quelle (Skalierbarkeit, Redundanz, flachere Strahlfluss­dichte)
- Fail-safe Strahldivergenz: Strahl wird bewusst defokussiert bei Tracking-Verlust; Leistungs­dichte unter MPE nach IEC 60825-1 auch bei Stromausfall
- Modulare Lastfolge­regelung: Anzahl aktiver Strahler skaliert mit momentaner Last
- Empfänger-Anordnung auf Rundführung mit Kippbarkeit in zwei Achsen pro Empfänger (Tracking-Erleichterung, Flexibilität bei Positionierung)

**Patentfamilie 6 — Lasertracker-Verfahren (Komponente 4):**

- Online-Kalibrier­verfahren für die Drohnen-Bearbeitungs-Kinematik mittels Lasertracker
- Online-Mess­verfahren mit Lasertracker und/oder Scanner unter Nutzung der Kenntnis der Achspositionen
- **Pose-Rekonstruktion der Drohne** durch TCP-Messung + Kenntnis aller Achs­positionen → inverse Kinematik → Drohnenpose mit hoher Genauigkeit, unabhängig von der IMU (umgeht IMU-Drift)
- Sensorfusion zwischen Lasertracker und IMU
- Offen: Strahler als Sensoren nutzen (zur Diskussion)

**Patentfamilie 1 (weiterer Aspekt) — Methode zur Kraftvorsteuerung
(Komponente 6):**

- Feedforward-Architektur vom CAM-Pfad bis in die Counter-Achsen
- Adaptive Korrektur der Vorsteuerung anhand des Disturbance-Observer-Residuums
- Bahnoptimierung: ruckminimale Bahnplanungen für seichtes Eintauchen
- Vorteil: Vorsteuerung schließt die Lücke zwischen reaktiver Bandbreite (~30 Hz) und Bearbeitungs­frequenzen (bis 200 Hz)

**Patentfamilie 2 — DC-Prozess­auslegung (Komponente 7):**

- Auslegungs­methode mit ganzzahliger Helix-Lag-Bedingung $\psi_\text{lag} = k \cdot \phi_p$ als Optimierungs­ziel
- Spezielle Werkzeug­geometrien (Helixwinkel, Zahnteilung) für definierte Werkstoffe und Schnitt­tiefen
- Online-Adaption der Schnitt­parameter
- Werkzeugkatalog für Luftfertigung allgemein
- Beispiel-Auslegung AlSi10Mg: $D = 10$ mm, $z = 6$, $\beta = 50°$, $a_p = 4{,}4$ mm → $k = 1{,}001$ ✓

**Patentfamilie 3 — Mehrstufige Regelung mit Disturbance Observer
(Komponente 8):**

- Frequenz­abhängige Aufteilung der Stör­kompensation auf Aktuator­klassen (Variable-Pitch hochfrequent, Hauptpropeller niederfrequent, optional Zusatz­propeller im mittleren Bereich)
- Disturbance-Observer-Auslegung für floating-base-Bearbeitungs­systeme mit zeitvariantem Trägheits­tensor
- Kopplung zur Vorsteuerung (Komponente 6) als geschlossener Lernkreis
- Nutzung der NC-Achsen zum Halten der Pose
- Zusatz­propeller-Anordnung als optionaler eigenständiger Aspekt

**Patentfamilie 8 — Heterogene Schwarm-Architektur (Komponente 9):**

⊳ Diese Familie ist die jüngste Erweiterung und entscheidet langfristig über die Skalierungs­perspektive der WMAN-Vision (von einer Drohne zu Schwärmen kleinster Fertigungs­einheiten).

- **Heterogene Schwarm-Architektur** mit drei statt zwei funktionalen Rollen: Bearbeitungs­drohnen, Versorgungs­drohnen, WPT-Strahler-Module. Koordination über rollenbasierte Verhandlungs­protokolle, nicht über homogene Boids-Regeln.
- **Dynamische WPT-Strahler-Zuteilung**: Endlich viele Strahler-Module versorgen variable Anzahl Bearbeitungs­drohnen. Allokator weist Strahler-Module den Ziel­drohnen zu, basierend auf Energiebedarf, Tracking-Sichtlinie und CAM-Plan-Vorhersage.
- **Räumliche Bearbeitungs­zonen-Aufteilung** im Mikrometer­bereich (im Unterschied zu klassischer Schwarm-Kollisions­vermeidung im Meter­bereich) bei *gleichzeitiger* Bearbeitung am gemeinsamen Werkstück.
- **Material-Versorgungs-Choreografie**: $K$ Versorgungs­drohnen versorgen $M$ Bearbeitungs­drohnen; Versorgungs­fenster werden mit Bearbeitungs­pausen aus dem CAM-Plan synchronisiert.
- **Verteilte Bauplanung mit lokaler Anpassung**: Gemeinsames Bauplan-Modell auf alle Drohnen verteilt; lokale Adaption nach gemessenen Ist-Ständen.
- **Energie-bewusste Bahnplanung**: Bahnen so gewählt, dass jede Drohne in Sichtlinie zu mindestens $j$ Strahler-Modulen bleibt.
- **Fail-safe-Schwarm**: Ausfall einer Bearbeitungs­drohne führt nicht zum Schwarm-Stillstand; verbleibende Drohnen übernehmen Restaufgabe nach prioritäts­basierter Neu­zuteilung.
- **Skalierbarkeit**: Architektur skalierbar von $M = 1$ (Einzeldrohne) bis $M \geq 10$ (Großbau) ohne strukturelle Änderung der Koordination.

⊳ **Abgrenzung zum Stand der Technik:** Existierende Aerial-AM-Schwärme (Imperial College / Kovač, Nature 2022) arbeiten homogen mit zwei Rollen (BuilDrone + ScanDrone), additiv mit leichten Materialien, sequentiell. WMAN-Schwarm unterscheidet sich strukturell: heterogen, additiv+subtraktiv kombiniert, physische Übergaben, Energie-Allokation, Mikrometer-Koordination.

### 22.6.3 Identifizierte Patentfamilien

Aus den Komponenten 1–9 ergeben sich **acht unterscheidbare
Patentfamilien**. Alle werden zunächst gleich priorisiert; eine
endgültige Priorisierung erfolgt nach dem Gespräch mit dem
Patentanwalt.

| Fam. | Schutzgegenstand | Komponente | Anwendungsbreite |
|:---:|---|:---:|---|
| **1** | Mehrebenen-Kraftkompensations-Kaskade + Methode zur Kraftvorsteuerung | 1, 6 | Drohnen mit Kraftausübung und Positionieraufgaben |
| **2** | DC-Prozess­auslegung beim Fräsen und verwandten Verfahren | 7 | Bohren, Drehen, Reiben — alle mehrschneidigen Verfahren mit periodischen Eingriffskräften |
| **3** | Mehrstufige Regelungs­architektur mit DOB und Aktuator-Kaskade | 8 | Floating-base-Bearbeitungs­systeme, Roboter mit elastischem Untergrund |
| **4** | Distribuierte WPT-Architektur mit fail-safe Strahldivergenz und modularer Lastfolge­regelung | 3, 5 | Drohnenbasierte WPT, Logistik, Landwirtschaft |
| **5** | Versorgungsdrohne mit teleskopierbarem Rüssel und Verfahren zur Materialübergabe im Flug | 2 | Andere Flug-Anwendungen, Logistik, Landwirtschaft |
| **6** | Lasertracker-basiertes Online-Kalibrier- und Mess­verfahren; Pose-Rekonstruktion über TCP-Messung und Achs­positionen | 4 | Mobile Bearbeitungs­systeme, Roboter-basierte Mess­anwendungen |
| **7** | Mobile WMAN-Bodenstation auf Anhängerbasis | 3 (Anhänger-Konfig.) | Stationäre WPT-Bodenstationen, Forschungs- und Pilotanlagen, mobile Energie­versorgung |
| **8** | Heterogene Schwarm-Architektur mit dynamischer WPT-Strahler-Zuteilung, räumlicher Bearbeitungs­zonen-Aufteilung im Mikrometer­bereich und energie-bewusster Bahnplanung | 9 | Logistik-Schwärme mit zentraler Energie­versorgung, kooperierende Roboter­zellen, Multi-Roboter-Anwendungen mit endlichen Ressourcen |

⊳ **Hinweis zur Aufteilung:** Die Methoden in Komponente 6
(Vorsteuerung) und Komponente 8 (DOB + Aktuator-Kaskade) sind
funktional zwei Seiten derselben Kompensations­architektur — prädiktiv
und reaktiv. Zur Diskussion mit Jan: ob als zwei eigenständige Familien
oder als zwei Aspekte einer übergeordneten Familie "Regelung"
angemeldet. Aus Sicht der Anwendungs­breite spricht viel für separate
Familien.

### 22.6.4 Liefer­dateien

Das Briefing wurde als LaTeX-Dokument gesetzt und als PDF an Jan
versandt:

- `wman_patent_briefing.pdf` — 16 Seiten, Hauptdokument
- `wman_patent_briefing.tex` — LaTeX-Quellcode für künftige Iterationen
- `Gesamtsystem_Seitenansicht.png` — Bezugszeichen 1–5 als Referenz
- `Gesamtsystem_Draufsicht.png` — räumliche Anordnung WPT-Strahler

`[neu, Sitzung 04.05.2026 — formales Patent-Briefing für Strategie-Termin]`

## 22.7 SPRIND-Wertesystem-Abgleich (L1)

⊳ **Status:** Analyse der ersten SPRIND-Podcast-Folge mit
Gründungsdirektor Rafael Laguna de la Vera (April 2021) als Quelle für
das implizite Wertesystem der Bundesagentur. Diese Analyse darf bei
keiner künftigen Antrags-Iteration vergessen werden.

### 22.7.1 Lagunas implizites Bewertungsraster

Aus dem 42-minütigen Podcast extrahiert, sieben Kriterien plus zwei
tonale Marker — das ist kein offizieller Kriterienkatalog, aber die
**Denke des Hauses**, durch die ein Antrag gelesen wird.

| Nr. | Kriterium | Lagunas O-Ton |
|:---:|---|---|
| 1 | Welt ist hinterher nicht mehr wie vorher | "Stadtbilder vorher, Stadtbilder nachher" |
| 2 | Nicht-Nullsummenspiel, Nutzen für Gesamtmenschheit | Verachtung von Plattform-Extraktivismus (Uber) |
| 3 | Dual-Use als Glücksfall | Internet als Beispiel: Militär → ziviler Massennutzen |
| 4 | Tal des Todes überbrücken | "Da, wo nichts geht, wo keines der Systeme greift" |
| 5 | Initial-Investment, das niemand sonst leisten kann | GPS, Internet, Chipindustrie als Vorbilder |
| 6 | Hochtalentierte Leute, die machen können | Anti-Bürokratie, "mal machen lassen" |
| 7 | SDGs und Dringlichkeit der Zeit | "Das steht in unserem Kriterienkatalog drin" |

⊳ **Tonale Marker:**

- **"Saubere Phase" statt "stinkige Phase":** Technologie soll
  ressourcen-, daten-, energie­bewusst sein. Anti-Plattform-
  Extraktivismus.
- **Europäische Werte als Exportschlager:** Humanistische Werte,
  Selbstverwirklichungs­recht des Einzelnen. Werte­basierte
  Technologie als Differenzierung gegen US- und China-Modelle.

⊳ **Lagunas persönliche Wunsch-Sprunginnovationen** (am Ende des
Podcasts):

1. **"Beliebig viel Energie umweltfreundlich erzeugt an jedem Ort der
   Welt"** — die rationale Wunschinnovation
2. **Leiden bis zum Tod abschaffen** — die emotionale Wunschinnovation

### 22.7.2 Wie WMAN gegen Lagunas Raster steht

| Kriterium | WMAN-Status | Bewertung |
|---|:---:|---|
| 1. Welt nicht mehr wie vorher | ✅✅ | Frage 11 ("Luft, Meer, Orbit, Mond, Mars") trifft genau |
| 2. Nicht-Nullsummenspiel | ⚠ implizit | Im Antrag nicht ausgesprochen — Lücke |
| 3. Dual-Use | ✅✅ | Patentfamilien 4 + 8 explizit auf breite Anwendung ausgelegt |
| 4. Tal des Todes überbrücken | ✅✅ | Frage 6 trifft Lagunas Definition perfekt |
| 5. Initial-Investment, niemand sonst | ✅✅ | 4 Mio. €, capability-first, hochriskant |
| 6. Hochtalentierte Leute | ⚠ | Namen fehlen in Frage 14 (bekannte Schwachstelle) |
| 7. SDGs | ⚠ | Komplett unerwähnt — Lücke |
| "Saubere Phase" / Werte | ⚠ | 210 kW Wallplug ohne Nachhaltigkeits-Kontextualisierung |
| Lagunas Energie-Wunsch | ⊕ Glücksfall | WPT-Komponente trifft sein Top-Thema, wird aber nicht angesprochen |

### 22.7.3 Drei Schärfungen mit höchster strategischer Wirkung

Diese drei Schärfungen sind **keine Detail-Verbesserungen**, sondern
Treffer auf das explizite Wertesystem des Hauses. 30 Minuten
Schreibarbeit, möglicher Unterschied zwischen "höfliche Ablehnung" und
"persönliche Empfehlung an Laguna".

⊳ **Schärfung A — Frage 0: Nicht-Nullsummen-Aspekt explizit**

Aktuell endet Frage 0 mit der allgemeinen Vision. Ergänzung als
zusätzlicher Satz:

> "WMAN schafft dabei neue Fertigungs­kapazität an Orten, wo sie heute
> physisch nicht existiert — Reparatur kritischer Infrastruktur
> in-situ, Bauteile am Bedarf. Es verdrängt keine bestehende
> Wertschöpfung, sondern erschließt neue."

→ Adressiert Lagunas zentrales Werturteil (Kriterium 2) direkt am
Anfang.

⊳ **Schärfung B — Frage 1: SDG-Bezug + saubere Phase**

Aktuell läuft Frage 1 abstrakt-manifesthaft. Ergänzung am Ende:

> "WMAN zahlt direkt auf die Nachhaltigkeitsziele 9 (Industrie/
> Innovation), 11 (Nachhaltige Infrastruktur), 12 (Verantwortungsvolle
> Produktion) und 13 (Klimaschutz) ein. Die Reduktion von Werkstück-
> Logistik, der Übergang von Komplettaustausch zu In-situ-Reparatur
> und der zielgenaue Material­einsatz im additiven Verfahren
> reduzieren Material­bedarf und Lebenszyklus-Emissionen drastisch —
> Hochleistungs­fertigung wird ressourcen­bewusst."

→ Trifft Kriterium 7 (SDGs) und schließt die "stinkige Phase"-Lücke
in einem Schritt.

⊳ **Schärfung C — Frage 11: Energie-Aspekt explizit**

Aktuell endet Frage 11 mit der Schwarm-Vision. Ergänzung:

> "Die in WMAN entwickelte drahtlose Energieübertragung über
> kilometer­weite Distanzen ist eigenständig anwendbar: Versorgung
> autonomer Systeme an Orten ohne Stromnetz, von der Logistik in
> entlegenen Regionen bis zu Mond- und Mars-Basen. WMAN adressiert
> damit nicht nur Fertigung, sondern liefert einen Baustein für die
> grundlegende Frage der dezentralen Energie­verteilung."

→ Spricht **direkt** Lagunas erste Wunsch-Sprunginnovation an. Wenn
der Antrag durch sein Büro läuft, ist das der Satz, bei dem er
aufmerksam wird.

### 22.7.4 Tonalität: Kantiger schreiben, wo es mutig sein darf

⊳ **Beobachtung:** Laguna spricht überhaupt nicht in Förderagentur-
Sprache. "Geil", "stinkige Phase", "abgehauen", "Plattformen
ausquetschen" — er mag keine Worthülsen.

⊳ **Vergleich:**

- **Antrag aktuell (Frage 11):** *"Diese Logik wäre zuerst in der Luft
  realisiert und würde von dort aufs Meer, in den Orbit, auf den Mond
  und auf den Mars reichen."*
- **Laguna im Podcast:** *"Ja, dann müssen wir halt endlich mal
  interplanetar und interstellar werden. Warum denn nicht? Warum
  denken wir immer so klein? Also raus damit!"*

⊳ **Empfehlung:** Bei Fragen 0, 11 und 13 etwas mutiger formulieren —
direkter, weniger glattgebügelt. Beispiel-Variante für Frage 11:
*"Warum sollte Fertigung an Fabriken gebunden bleiben? Sie muss es
nicht. WMAN ist der erste Beweis dafür."* Bei den restlichen Fragen
sachlich bleiben — das ist der Ton, den ein Mischpanel aus Laguna-
Haus und externen Gutachtern lesen kann.

### 22.7.5 Die "vergessbare" Lehre

Diese sieben Kriterien plus drei Schärfungen sind **kein nachträg­licher
Detail-Schliff**. Sie sind **die Linse**, durch die ein Mitarbeiter
des Laguna-Hauses einen Antrag liest. Wenn der Antrag in die nächste
Iteration geht, müssen die drei Schärfungen drin sein — sonst
verschenkt der Antrag eine messbare Trefferchance.

⊳ **Reminder für künftige Sitzungen:** Bei jeder Antrags-Iteration
zuerst dieses Kapitel öffnen und die Schärfungs-Tabelle (22.7.3)
durchgehen, bevor Detail-Änderungen am Wortlaut diskutiert werden.

`[neu, Sitzung 04.05.2026 — Wertesystem-Abgleich aus Laguna-Podcast Folge 1]`

\newpage

# 23 Versionsgeschichte dieses Dokuments

| Datum | Version | Autor | Änderungen |
|---|---|---|---|
| 2026-04-28 | 0.1 | Claude (Sitzung Was) | Erstaufstellung des Skeletts: Header, Vorwort, Kapitel 1–20, Bezugszeichen­system, Quellenverzeichnis |
| 2026-04-30 | 0.2 | Claude (Sitzung Was) | Massenkette von innen nach außen kausal aufgebaut; ISO-Achs-Konvention (B/C statt A/B); Hover-Leistung korrigiert von 67 kW → 31 kW (DJI-FC100-Propeller); Energiekette komplett neu skaliert (Wallplug 210 kW statt 450 kW); DJI FC100 als Trägerplattform Phase 1–3 in Kapitel 4 verankert |
| 2026-04-30 | 0.3 | Claude (Sitzung Was) | Reserve-Aufschlüsselung der ~10 kW Hover-Differenz strukturiert dokumentiert (Kapitel 21.11a); modulare Lastfolgeregelung der WPT-Strahler als Energie-Knopfregler eingeführt (Kapitel 8.6c und 21.11b); Patentfamilie 4 erweitert um Aspekt B "Modulare Lastfolgeregelung" (Kapitel 11.5) |
| 2026-04-30 | 0.4 | Claude (Sitzung Was) | Mobile Diesel-Bodenstation (Hahn & Sohn HDE250RST3-Klasse) als Stromversorgungs-Option dokumentiert (Kapitel 21.21a/b); strategischer Wert für ortsunabhängige WMAN-Vision aufgezeigt; Patentfamilie 7 "Mobile WMAN-Bodenstation" eingeführt (Kapitel 11.8); Anwendungsbeispiel DB-Netz-Weichenreparatur konkretisiert |
| 2026-04-30 | 0.5 | Claude (Sitzung Was) | Aktuator-Zeitkonstanten und Bandbreiten in IEEE-konformer Notation dokumentiert (Kapitel 21.23a); zwei Plots eingefügt: Sprungantworten aller 9 Aktuatoren und Frequenz-Hierarchie der Reglerkaskaden; physikalische Begründung der Reglerstufen­bandbreiten (15 Hz Drohnen-Lage durch Vertikalrotor-Zeitkonstante limitiert) |
| 2026-04-30 | 0.6 | Claude (Sitzung Was) | Variable-Pitch-Kompensationsrotor mit $\tau_p = 5$ ms / $f_{BW} = 31{,}8$ Hz aus Drake-Modell dokumentiert (war bisher als Drehzahl­geregelter Endeffektor-Gegenrotor mit $\tau_h = 20$ ms eingetragen); Sprungantworten-Plot um Subplot (i) Vertikalrotor-vs-Variable-Pitch-Vergleich erweitert (Faktor 16 Geschwindigkeitsunterschied); Bandbreiten-Hierarchie aktualisiert; Auslegungsentscheidung Variable-Pitch begründet |
| 2026-04-30 | 0.7 | Claude (Sitzung Was) | Sensorik-Kette in Kapitel 21.23b kanonisch dokumentiert: 31 Sensorkanäle in 7 Subsystemen mit Update-Rate, Auflösung, Latenz, Hardware-Klasse; Sensor-Hierarchie-Plot über vier Größenordnungen; Reglerschleifen-Zuordnung visualisiert; drei Sensorfusions-Strategien (Drohnen-Pose-EKF, TCP-Pose-Kalman, Disturbance-Observer für Bearbeitungs­kraft­schätzung) beschrieben; fünf Konsequenzen für die Auslegung herausgearbeitet |
| 2026-04-30 | 0.8 | Claude (Sitzung Was) | Vertiefte Trägheits­tensor-Analyse als Antwort auf Übergabe-Notiz: Kapitel 21.6a "Kraftlinien-Anforderung an Counter-Pakete" mit konstruktiver Spec ($\bar{y}$-Schwerpunkt-Übereinstimmung von Counter und Nutz­paket); Kapitel 21.6b "Trägheits­tensor-Variation — quantitative Bewertung" mit drei Eulergleichungs-Termen, Tabellen­vergleich Hover/Bearbeitung/Worst-Case, Schwerelosigkeits-Argument ("Drohne wird durch Kräfte und Momente gestört, nicht durch Trägheit"); Patent­familie 1 erweitert um Aspekt B "Differentieller Trägheits­kompensator" mit fünf Realisierungs­varianten als Unter­ansprüche |
| 2026-05-04 | 0.9 | Claude (Sitzung Was) | Neues Kapitel 22 "SPRIND-Antrag" eingeführt: Arbeitsversion der 16 Antworten kanonisch dokumentiert, kritische Kalter-Gutachter-Bewertung mit fünf positiven Stärken und sieben Schwachstellen, fünf priorisierten Schärfungen für Iteration 2, Patent-Strategie vor Einreichung. Versionsgeschichte zu Kapitel 23 verschoben. Strategische Klarheit: Patentanmeldung der Familien 1, 2, 4 vor SPRIND-Einreichung; Anhänge auf 5 kuratierte Dokumente reduzieren statt komplette Wissensdatei mitzusenden |
| 2026-05-04 | 1.0 | Claude (Sitzung Was) | Patent-Briefing für Patentanwalt Jan finalisiert: LaTeX-Dokument (16 Seiten) mit acht Komponenten, sieben Patentfamilien, Bezugszeichen-Tabellen, Bildanlagen. Kanonische Spec aller Patent-Aspekte als neues Unterkapitel 22.6 ins Master-Dokument aufgenommen. Wichtige Schärfungen aus Was-Iteration: (1) Kraftlinien-Spec als Funktionsprinzip statt numerischer Toleranz; (2) Pose-Rekonstruktion der Drohne aus TCP-Messung + Achspositionen ergänzt (Patentfamilie 6, umgeht IMU-Drift); (3) Materialübergabe-Sequenz Versorgungsdrohne als eigenständige Methode; (4) Bahnoptimierung mit ruckminimaler Planung (Komponente 6); (5) Werkzeugkatalog für Luftfertigung als breite Schutzschicht (Komponente 7); (6) Nutzung der NC-Achsen zum Halten der Pose (Komponente 8); (7) Empfänger-Rundführung mit Kippbarkeit (Komponente 5). Alle sieben Patentfamilien zunächst gleich priorisiert; finale Reihenfolge nach Strategie-Termin mit Jan |
| 2026-05-04 | 1.1 | Claude (Sitzung Was) | Komponente 9 "Methode zur Schwarm-Steuerung" als neue Patentfamilie 8 ergänzt. Heterogene Schwarm-Architektur mit drei funktionalen Rollen (Bearbeitung/Versorgung/Energie) als Skalierungs­perspektive der WMAN-Vision. Acht Patent-Schutzaspekte: heterogene Architektur, dynamische WPT-Strahler-Zuteilung, räumliche Mikrometer-Koordination, Material-Choreografie, verteilte Bauplanung, energie-bewusste Bahnplanung, Fail-safe-Schwarm, Skalierbarkeit. Klare Abgrenzung zum Stand der Technik (Imperial College / Kovač Aerial-AM Nature 2022 ist homogen, additiv, sequentiell — WMAN ist heterogen, additiv+subtraktiv, gleichzeitig). Patent-Briefing-PDF auf 16 Seiten erweitert; Patentfamilien-Tabelle als longtable formatiert für sauberen Seitenumbruch |
| 2026-05-04 | 1.2 | Claude (Sitzung Was) | Neues Kapitel 22.7 "SPRIND-Wertesystem-Abgleich" eingeführt: Analyse der ersten SPRIND-Podcast-Folge mit Gründungsdirektor Rafael Laguna de la Vera als Quelle für das implizite Bewertungsraster der Bundesagentur. Sieben Kriterien identifiziert plus zwei tonale Marker und Lagunas persönliche Wunsch-Sprunginnovationen (Energie + Schmerzfreiheit). WMAN-Status: stark auf Kriterien 1, 3, 4, 5; Lücken auf Kriterien 2 (Nicht-Nullsummenspiel), 7 (SDGs), saubere Phase. Drei priorisierte Schärfungen für Iteration 2 formuliert: (A) Frage 0 mit Nicht-Nullsummen-Aspekt, (B) Frage 1 mit SDG-Bezug + saubere Phase, (C) Frage 11 mit Energie-Aspekt als direkter Treffer auf Lagunas Top-Wunschthema. Strategischer Glücksfall: WPT-Komponente trifft Lagunas erste Wunsch-Sprunginnovation (dezentrale Energie­verteilung) — bislang im Antrag nicht angesprochen. Reminder: Bei jeder künftigen Antrags-Iteration zuerst Kapitel 22.7 öffnen und Schärfungs-Tabelle durchgehen |
| 2026-05-04 | 1.3 | Claude (Sitzung Was) | Neues Kapitel 21.6c "Anordnungs­geometrie der Variable-Pitch-Kompensations­rotoren" eingeführt als Antwort auf das Hebelarm-Problem zwischen Prozesskraft und Kompensations­schub. Das Idealbild aus Kapitel 21.6a (kollineare Wirkungslinien) ist statisch korrekt, aber konstruktiv nicht trivial einzuhalten — typischer Versatz 10–30 cm erzeugt bei 100 N Prozesskraft ein Restmoment von 20 Nm, das die Drohne ohne Gegenmaßnahme in 100 ms um 11° kippen würde. Vier Anordnungs­varianten dokumentiert: (A) Propeller-Paar symmetrisch zur Werkzeugachse — geometrische Lösung ohne Regelungs­zusatz, Standard für Phase 1–3; (B) einzelner Propeller mit Hauptrotor-Differential — bandbreiten­begrenzt; (C) vier Propeller in Tetraeder-Anordnung als 6-DoF-TCP-Aktuator — Phase 4–5-Option; (D) hybride Konfiguration. Auslegungs­regeln und offene Engineering-Fragen für Phase-2-CFD dokumentiert. Patentrelevanz: ergänzt Patentfamilie 1 um neuen Schutzanspruch zur Anordnungs­geometrie — wird im nächsten Patent-Briefing-Update für Jan ergänzt |

## 21.1 Wichtige Korrekturen gegenüber älteren Quellen

### Korrekturen vom 30.04.2026 (Version 0.2)

- ✗ **Hover-Leistung 67 kW** (Vorgängerversion dieses Dokuments,
  Kapitel 4.4) — falsch. Korrekter Wert ✓ **~31 kW elektrisch**
  (Kapitel 4.5). Begründung: Drake-config-Werte verwendeten
  0,71 m Propellerdurchmesser, was für 170 kg MTOW deutlich zu klein
  ist. Industriestandard für 170-kg-Heavy-Lift-Drohnen ist
  **1,575 m** (DJI-FC100, 62 inch). Damit sinkt die effektive
  Aktuator-Scheibe von 1,58 m² auf 7,79 m² — Faktor 5 — und die
  Hover-Leistung von 67 kW auf ~31 kW. Realitätsabgleich: DJI FC100
  fliegt mit ~17 kW bei 150 kg MTOW, unsere konservative Auslegung
  mit 31 kW enthält Reserve. Korrekturdatum: 30.04.2026.

- ✗ **Bodenseitige Wallplug-Leistung 400–575 kW** (Vorgängerversion,
  Kapitel 8.6) — falsch. Korrekter Wert ✓ **~210 kW**. Folgt direkt
  aus der korrigierten Hover-Leistung. Damit bleibt die WMAN-WPT-Anlage
  in einer industriell vernünftigen Größenordnung.
  Korrekturdatum: 30.04.2026.

- ✗ **Anzahl 2-kW-Strahler 85** (Zwischenrechnung) — überholt. Korrekt
  sind ✓ **~43 Strahler** (38 + 10 % Reserve). Diese Zahl passt zur
  9-Gimbal-Architektur des bestehenden Demonstrators (9 × ~5 = 45),
  was retrospektiv zeigt, dass die 9-Gimbal-Auslegung von Anfang an
  für die *richtige* Hover-Leistung gemacht war.
  Korrekturdatum: 30.04.2026.

- ✗ **Drake-config-Counter-Massen** 10 / 27,5 / 62,5 kg — Schätzwerte
  ohne saubere kausale Ableitung. Korrekt ✓ **8,8 / 20,6 / 46,2 kg**
  aus rekursiver Newton-3-Bilanz mit Komponentenmassen aus Kapitel 21.
  Korrekturdatum: 30.04.2026.

- ✗ **Achs-Konvention "RotX = A, RotY = B"** (Drake-config) — nicht
  ISO-konform. Korrekt ✓ **B = Drehung um Y, C = Drehung um Z**.
  Im Master-Dokument konsequent ISO-Notation, Reihenfolge der
  kinematischen Kette von außen nach innen: X-Y-Z-C-B-Werkzeug.
  Korrekturdatum: 30.04.2026.

- ✗ **Aufgabentrennung "Drohnenanteil 70 kg incl. Akku"** — vereinfacht
  und falsch. Korrekt nach DJI-FC100-Daten ✓ **Drohnenstruktur 60 kg
  + Akku 14,7 kg + Reserven 5 kg = 80 kg Drohnenanteil**.
  Korrekturdatum: 30.04.2026.

### Korrekturen vom 28.04.2026 (Version 0.1)

- ✗ **Hover-Leistung 10 kW** (in `[claude.md Drake]`, Zeile 433) — falsch.
  Damals korrigiert auf "~67 kW elektrisch" — *diese Korrektur war
  aber selbst falsch* (siehe oben). Heute korrigiert auf ~31 kW.

- ✗ **Multimode-Faser zwischen LPC und Druckkopf** — gehört nicht ins
  aktuelle Konzept. War Teil eines früher diskutierten Cat's-Eye-
  Designs mit optischem Fertigungs­strahl, das verworfen wurde
  zugunsten der Architektur "Fertigungsenergie elektrisch über
  100-V-Bus". Korrekturdatum: 28.04.2026.

- ✗ **40-50 kg MTOW** (frühere Studie aus dem Razer-Blade-Chat,
  06.04.2026) — überholt. Aktuelle MTOW ✓ **170 kg**.
  Korrekturdatum: 28.04.2026.

- ✗ **Patentvorschlag "frequenzbasierte Entkopplung" als 3. Patent**
  (aus früherer ChatGPT-Sitzung) — redundant. Ist Aspekt der
  Mehrebenen-Kraftkompensations-Kaskade (Kapitel 7) bzw. der
  mehrstufigen Regelung (Kapitel 11.4). Nicht eigenständig anmelden.
  Korrekturdatum: 28.04.2026.

- ✗ **Patentvorschlag "Prozessauslegung für fliegendes Fräsen" als
  nachrangig** (aus früherer ChatGPT-Sitzung) — falsch eingeordnet.
  Das ist tatsächlich Patentfamilie 2 (DC-Resonanz-Theorem,
  Kapitel 6/11.3) und gehört zu den **Kernpatenten**, weil eigenständig
  wertvoll und mathematisch sauber. Korrekturdatum: 28.04.2026.
---
title: "WMAN — Wireless Manufacturing"
subtitle: "Wissensdatei: Single Source of Truth für SPRIND-Antrag, Patente und wissenschaftliche Veröffentlichungen"
author: "Picum"
date: "Stand: 12. Mai 2026 (v1.8 — Tilthex-Architektur)"
lang: de
documentclass: scrartcl
papersize: a4
fontsize: 11pt
geometry:
  - margin=2.5cm
toc: true
toc-depth: 3
numbersections: true
header-includes:
  - \usepackage{amsmath}
  - \usepackage{amssymb}
  - \usepackage{siunitx}
  - \usepackage{hyperref}
  - \hypersetup{colorlinks=true, linkcolor=blue, urlcolor=blue}
---

# Vorwort und Lesehinweise

## Zweck dieses Dokuments

Diese Datei ist die **zentrale Wissensbasis** des Projekts WMAN — *Wireless
Manufacturing*. Sie sammelt das gesamte derzeitig dokumentierte Wissen,
die getroffenen Designentscheidungen, die offenen Fragen, die mathematischen
Grundlagen und die strategischen Argumente an einem Ort.

Aus dieser Datei werden alle weiteren Dokumente destilliert:

- **Hauptantrag SPRIND** (in der Antragsformularform — bereits vorhanden in Arbeitsversion)
- **Anhang A** Detaillierte technische Systembeschreibung
- **Anhang B** Wissenschaftliche Abhandlung (Mathematik der DC-Resonanz, Mehrebenen-Kraftkompensation)
- **Anhang C** Simulationsergebnisse mit Diagrammen
- **Anhang D** Risikoregister
- **Anhang E** Detaillierter Arbeits- und Finanzierungsplan
- **Patent-Erfindungsmeldungen** (vier bis sechs Familien — siehe Kapitel 11)
- **Habilitationsschrift** (mittelfristig — siehe Kapitel 13)

## Lesehinweise

**Tiefenstufen pro Themenkomplex.** Wo möglich folgt jeder Block dieser
Struktur:

- **L1 — Kernidee** (1–2 Sätze, allgemeinverständlich → Quelle für Übersichtstexte)
- **L2 — Technische Beschreibung** (mehrere Absätze, Fachsprache aber ohne tiefe Mathematik → Quelle für Detailtexte und SPRIND-Anhang A)
- **L3 — Mathematik / Formeln** (Herleitungen, Verifikation, Quellen → Anhang B und Veröffentlichungen)
- **L4 — Patentkandidaten** (Anspruchsskizzen → Erfindungsmeldungen für Patentanwalt)

Nicht jeder Block hat alle vier Stufen. Ein Block, der nur eine Idee dokumentiert, hat oft nur L1.

**Quellenmarkierungen.** Jede Aussage wird mit einer Kurzmarke versehen:

- `[claude.md WPT]` — claude.md des 9-Gimbal-Tracking-Demonstrators
- `[claude.md Drake]` — claude.md des Drake-Simulationsprojekts der Bearbeitungsdrohne
- `[config.yaml]` — config.yaml des Drake-Simulationsprojekts
- `[VALIDATION.md]` — VALIDATION.md des Drake-Simulationsprojekts
- `[Antragsformular]` — Arbeitsversion SPRIND-Antrag
- `[Bild Draufsicht]` / `[Bild Seitenansicht]` / `[Bild Brücke]` — die hochgeladenen Renderings
- `[Sprachnachr.]` — Sprachnachrichten-Transkripte vom 28.04.2026
- `[DC-Theorem]` — `wman_resonance_theorem.md` aus früherer Sitzung
- `[Recherche]` — Webrecherche dieser Sitzung
- `[past chat]` — frühere Claude-Chats (mit Datum, sofern bekannt)
- `[neu]` — In dieser Sitzung neu festgelegt
- `[zu klären]` — Lücke, Antwort offen
- `[zu verifizieren]` — Aussage steht, müsste aber gegengeprüft werden

**Gestaltungselemente:**

- ⚠ Markiert Lücken und offene Fragen
- ✓ Markiert verifizierte und stabile Aussagen
- ✗ Markiert wissentlich falsche oder überholte Aussagen, die zur Vermeidung von Verwechslung dokumentiert sind
- ⊳ Markiert Auslegungsentscheidungen, die explizit getroffen wurden
- ⊕ Markiert Erweiterungspotential für später (Habilitation, Folgeprojekte)

## Versionierung

Diese Datei wird inkrementell erweitert. Bei größeren Änderungen einer
Auslegung wird der alte Wert mit ✗ markiert und der neue mit ✓ neben
einer Begründung. So bleibt die Entscheidungsgeschichte nachvollziehbar.

**Changelog (Auszug):**

- **v1.8 (12.05.2026):** Kapitel 7.3 grundlegend überarbeitet. Die
  ursprüngliche 2-Propeller-Endeffektor-Konfiguration wird auf eine
  **6-Propeller-Tilthex-Anordnung** erweitert (60°-Hexagon, Mischform-Tilt
  $\gamma = 75°$, Tilt-Winkel $\alpha = 45°$). Damit volle 6D-Wrench-
  Aktuierung statt nur ein Schub­vektor. Zwei Konfigurationen
  (WMAN-Lite mit F90-Klasse, WMAN-Pro mit MN4010-Klasse) als
  Baukasten-Architektur. Vier-Schichten-Aktuator-Hierarchie mit
  expliziter Frequenz­bereichs-Aufteilung. Patentkern (7.7) entsprechend
  überarbeitet. BART-Versuch bleibt unverändert als reduzierte
  Variante mit 2 Propellern (siehe 7.3.8).
- **v1.7 (09.05.2026):** Kapitel 22.8 für BART-Verifikations­versuch.
  AlMgSi1, Material­wechsel, ADXL345-Sensorik.
- **v1.5 (28.04.2026):** Erste konsolidierte Fassung.

## Sprache

Die Datei ist auf Deutsch verfasst, weil SPRIND und die deutsche
Patentanmeldung deutsch sind. Englischsprachige Veröffentlichungen
werden später aus dieser Quelle übersetzt.

## Druckbarkeit

Die Datei ist Markdown mit Pandoc-LaTeX-kompatiblen Formeln (`$...$`
inline, `$$ ... $$` für Display). Sie kann zu jedem Zeitpunkt mit
einem Befehl der Form

```bash
pandoc wman_master.md -o wman_master.pdf --pdf-engine=xelatex \
  --toc --number-sections
```

zu einem typografisch sauberen PDF kompiliert werden. Im Markdown-
Preview von PyCharm, VSCode oder Obsidian ist sie direkt lesbar
(Formeln werden via MathJax/KaTeX gerendert).

\newpage
# 1 Vision und Kernnarrativ

## 1.1 Slogan und Vision (L1)

**WMAN — Wireless Manufacturing.** Die Logik des WLAN, übertragen auf
die Fertigung: WLAN hat den Datentransport vom Kabel befreit, WMAN
befreit die Fertigung von der Halle, von der Lieferkette, vom
vorbereiteten Ort. Was gebraucht wird, entsteht direkt dort, wo es
gebraucht wird. `[Antragsformular]`

Ein **Brückenmonument am Reichstag in Berlin** ist der erste sichtbare
Beweis: drei Meter Spannweite, ein Meter Breite, topologieoptimierter
Aluminium-Tragwerksabschnitt, im Flug gedruckt und gefräst.
`[Antragsformular] [Bild Brücke]`

## 1.2 Ausführliche Vision (L2)

Heute entsteht Wertschöpfung meist nur dort, wo große Fabrikhallen,
schwere Maschinen, Energie, Transport, Personal und Infrastruktur
bereits vorhanden sind. Was gebaut, repariert oder verändert werden
müsste, passiert deshalb meist nicht dort, wo der Bedarf ist, sondern
dort, wo die Voraussetzungen schon stehen. WMAN kehrt dieses Prinzip
um: Nicht der vorbereitete Ort bestimmt, was möglich ist, sondern der
Bedarf. `[Antragsformular]`

Den ersten Paradigmenwechsel hat Picum bereits seit 2017 industriell
bewiesen: **mobile bodengebundene Präzisionsroboter** für Materialabtrag
und Materialaufbau, die seit Jahren im realen Einsatz an
produktionskritischen Werkstücken arbeiten — der Sprung von "das
Bauteil muss zur großen Maschine" zu "die kleine Maschine kommt zum
Bauteil". `[past chat] [Antragsformular]`

WMAN ist der zweite Paradigmenwechsel: **fliegende Präzisionsfertigung**.
Der Sprung von "die Maschine kommt zum Bauteil über den Boden" zu
"die Maschine kommt zum Bauteil durch die Luft, ohne feste
Infrastruktur". `[Antragsformular]`

## 1.3 Die vier Kernfragen als Strukturträger (L1)

Die gesamte Antragsdramaturgie und damit auch diese Wissensdatei sind
auf vier offene Kernfragen aufgebaut, deren gemeinsame Lösung das
WMAN-Prinzip erst möglich macht: `[Antragsformular]`

1. **Wie übt ein fliegendes System präzise Kräfte aus?**
   → Mehrebenen-Kraftkompensations-Kaskade
   (Kapitel 6, 7)
2. **Wie positioniert es seinen Wirkpunkt präzise?**
   → 5-Achs-Präzisionskinematik mit aktiver TCP-Stabilisierung
   (Kapitel 5)
3. **Wie arbeitet es dauerhaft?**
   → Drahtlose Energieversorgung über Laserlink (WPT)
   (Kapitel 8)
4. **Wie versorgt es sich autonom mit Material?**
   → Versorgungsdrohne mit teleskopierbarem Materialrüssel
   (Kapitel 9)

## 1.4 Die langfristige Skalierungslinie (L1)

Über den ersten Demonstrator (Brückenmonument) hinaus sind drei
Skalierungsstufen sichtbar: `[Antragsformular]`

1. **Kurzfristig** — sichtbarer Beweis: Brückenmonument Berlin am Reichstag
2. **Mittelfristig** — erste Märkte: in-situ-Reparatur (DB Netz Weichen),
   Aerospace-Strukturreparatur, Großbauteilfinishing, AM-Nachbearbeitung
3. **Langfristig** — distributed manufacturing: Schwärme kleinster
   Fertigungseinheiten, Spin-offs Meer / Orbit / Mond / Mars
   (Programmable Matter)

## 1.5 Picum als Träger der Vision (L1)

Picum ist eine 2017 gegründete Ausgründung der Leibniz Universität
Hannover (EXIST-Forschungstransfer 2015). Zwei TRL-9-Systeme stehen
seit Jahren industriell im Einsatz: ein mobiler Fräsroboter (BART)
und ein mobiles Laser-Cladding-System (LISA). Beide funktionieren
in industriellen Werkhallen ohne klimatisierte Räume, an
produktionskritischen Werkstücken im siebenstelligen Investitionsbereich.
`[Antragsformular] [past chat]`

WMAN ist die nächste Stufe — strukturell als **separate Forschungseinheit**
geplant, mit Lizenzrechten zurück zur bestehenden Picum für die mobile
Bodenkomponente, um eine saubere Trennung zwischen industriellem
Kerngeschäft und SPRIND-finanzierter Sprunginnovationsforschung zu
gewährleisten. `[past chat]`

\newpage
# 2 Bezugszeichen und Nomenklatur

## 2.1 Hauptkomponenten (aus den Renderings)

Diese Bezugszeichen sind konsistent durch das gesamte Dokument und
sollen später so auch in die Patentschriften übernommen werden.

| Bezugszeichen | Bedeutung |
|---:|---|
| **1** | Hauptdrohne (Bearbeitungsdrohne, Octocopter, ~170 kg MTOW) |
| 1.1 | Bearbeitungskinematik (5-Achs, ~100 kg) |
| 1.2 | Bearbeitungshaube (Strömungskörper über der Kinematik) |
| 1.3 | Drohnenrahmen (4 Arme mit je 2 koaxialen Motoren) |
| 1.4 | Tilthex-Propeller-Cluster (sechs Propeller in 60°-Hexagon am Spindelträger) |
| 1.5 | Spindel-Werkzeug-Einheit (Frässpindel mit Werkzeug) |
| 1.6 | Druckkopf (Wire-DED, alternativ zur Frässpindel) |
| 1.7 | Receiver-Einheit (LPC-Array, am Drohnenrahmen) |
| 1.8 | Akku- / Pufferkondensator-Bank (Zwischenkreis) |
| **2** | Versorgungsdrohne (Quadcopter, kleiner) |
| 2.1 | Teleskopierbarer Materialrüssel |
| 2.2 | Drahtspule (oder Pulvervorrat in späteren Stufen) |
| 2.3 | Drahtfördereinheit |
| **3** | Bodenstation (mehrere Laser-Emitter) |
| 3.1 | Faserlaser-Quelle |
| 3.2 | Strahlführung (Spiegel, Beam Expander) |
| 3.3 | Pointing-Gimbal je Emitter |
| 3.4 | Versorgungsanschluss (Netzanschluss, Kühlung) |
| **4** | Lasertracker (externes Messsystem für TCP-Pose) |
| **5** | Receiver-Optik (auf Drohne, Sammellinse / Apertur) |

`[Bild Draufsicht] [Bild Seitenansicht] [Sprachnachr.]`

## 2.2 Koordinatensysteme

| Symbol | Bedeutung |
|---:|---|
| $\mathcal{F}_W$ | Weltfestes Koordinatensystem (Ursprung an der Bodenstation) |
| $\mathcal{F}_D$ | Drohnenfestes Koordinatensystem (Ursprung im Drohnenschwerpunkt) |
| $\mathcal{F}_K$ | Kinematikbasis-Koordinatensystem (Ursprung an der Anbindung Drohne ↔ Kinematik) |
| $\mathcal{F}_T$ | Werkzeug-Koordinatensystem (TCP, Tool Center Point) |
| ${}^W \mathbf{T}_D$ | Pose der Drohne im Weltframe |
| ${}^D \mathbf{T}_T(q)$ | Pose des TCP relativ zur Drohne, abhängig von Achskoordinaten $q$ |
| ${}^W \mathbf{T}_T = {}^W \mathbf{T}_D \cdot {}^D \mathbf{T}_T(q)$ | Gesamttransformation |

`[reglererweiterung.md] [neu]`

## 2.3 Symbole für Massen, Trägheiten, Kräfte

| Symbol | Bedeutung | Wert (sofern festgelegt) |
|---:|---|---|
| $m_\text{ges}$ | Gesamtmasse Hauptdrohne (MTOW) | 170 kg `[claude.md Drake]` |
| $m_D$ | Drohnenmasse ohne Kinematik | 70 kg (Frame 25 + Elektronik 5 + Akku 30 + Motoren 8×1,2) `[config.yaml]` |
| $m_K$ | Kinematikmasse gesamt | 100 kg (Struktur 50 + bewegte Körper 50) `[config.yaml]` |
| $m_K^\text{bew}$ | Bewegte Kinematikmasse (für Newton-3-Bilanz) | 35 kg `[claude.md Drake]` |
| $m_{c,x}, m_{c,y}, m_{c,z}$ | Counter-Massen Linearachsen | 62,5 / 27,5 / 10 kg `[config.yaml]` |
| $I_{c,\text{rotx}}, I_{c,\text{roty}}$ | Trägheitsmomente Schwungausgleich | 0,09 / 0,04 kg·m² `[config.yaml]` |
| $T_\text{max}$ | Maximalschub gesamt | 4 × 740 N = 2960 N `[config.yaml]` |
| $T_\text{hover}$ | Hover-Schub | 1667 N (= 170 kg × 9,81) |
| $\bar F_\text{cut}$ | Mittlere Bearbeitungskraft | 10 N (Referenzfall HSM Alu) `[config.yaml]` |

## 2.4 Symbole Regelung und Sensorik

| Symbol | Bedeutung | Wert |
|---:|---|---|
| $f_s^\text{enc}$ | Abtastrate Achs-Encoder | 4000 Hz `[config.yaml]` |
| $f_s^\text{ctrl}$ | Controller-Rate Kinematik-Servo | 4000 Hz (Ziel, Beckhoff EtherCAT) ⚠ `[claude.md Drake]` |
| $f_s^\text{tcp}$ | Update-Rate TCP-Lasertracker | 200 Hz `[config.yaml]` |
| $f_s^\text{imu}$ | Update-Rate IMU | 1000 Hz `[config.yaml]` |
| $f_s^\text{att}$ | Update-Rate Drohnen-Lageregelung | 500 Hz `[config.yaml]` |
| $\text{BW}_\text{servo}$ | Bandbreite Kinematik-Servo | ~32 Hz (PT1, $T_C = 5$ ms) `[config.yaml]` |
| $\text{BW}_\text{att}$ | Bandbreite Drohnen-Lage | 15 Hz `[config.yaml]` |
| $\text{BW}_\text{pos}$ | Bandbreite Drohnen-Position | 2,5 Hz `[config.yaml]` |

## 2.5 Symbole Bearbeitung (Fräsen, DC-Theorem)

| Symbol | Bedeutung |
|---:|---|
| $D, R$ | Werkzeugdurchmesser, -radius |
| $z$ | Zähnezahl |
| $\beta$ | Helixwinkel |
| $a_p$ | Axiale Schnitttiefe |
| $a_e$ | Radiale Schnitttiefe (Eingriff) |
| $f_z$ | Vorschub pro Zahn |
| $v_c$ | Schnittgeschwindigkeit |
| $n$ | Drehzahl |
| $\varphi_p = 2\pi/z$ | Pitch-Winkel zwischen Schneiden |
| $\psi_\text{lag} = a_p \tan\beta / R$ | Helix-Lag-Winkel |
| $\varphi_\text{eng}$ | Eingriffswinkelbreite |

`[DC-Theorem]`

\newpage
# 3 Systemarchitektur — Übersicht

## 3.1 Komponenten und ihre Rollen (L1)

WMAN besteht aus drei räumlich getrennten Hauptkomponenten:

1. **Hauptdrohne (1)** — fliegende Plattform mit 5-Achs-Bearbeitungs­kinematik.
   Sie ist der eigentliche Wirkkörper: sie führt das Werkzeug an die
   Bearbeitungsstelle, übt Kräfte aus, hält den Wirkpunkt im Raum
   stabil. `[Bild Seitenansicht]`

2. **Versorgungsdrohne (2)** — kleinerer Quadcopter, der seitlich
   außerhalb des Downwash der Hauptdrohne fliegt und Material
   (Schweißdraht im ersten Aufbau) über einen teleskopierbaren Rüssel
   (2.1) liefert. `[Sprachnachr.]`

3. **Bodenstation (3)** — stationäre Anlage mit mehreren Faserlaser-Quellen.
   Sie versorgt die Hauptdrohne über drahtlose Energieübertragung
   (Laser → LPC) und kommuniziert mit allen Flugkomponenten. Ein
   externer **Lasertracker (4)** liefert die TCP-Pose im Weltframe.
   `[Bild Draufsicht]`

## 3.2 Energie- und Materialfluss (L2)

```
                         BODENSTATION (3)
                              |
                              | Faserlaser 1064–1080 nm
                              | (mehrere Strahlen, getrackt)
                              |
                              v
          +-------------------------------------+
          |       HAUPTDROHNE (1)               |
          |                                     |
          |  Receiver/LPC (1.7) -> 100-V-Bus    |  <-- VERSORGUNGSDROHNE (2)
          |       |                             |       Drahtnachschub
          |       |--> Hauptmotoren (Hover)     |       über Rüssel (2.1)
          |       |--> Servomotoren Kinematik   |
          |       |--> Bordnetz (Avionik)       |
          |       |--> Druckkopf (1.6) elek.    |
          |                                     |
          |  Kinematik (1.1) -> TCP             |
          +------------------+------------------+
                             |
                             | mechanische Wirkkraft
                             |
                             v
                         WERKSTÜCK
```

`[Sprachnachr.] [neu]`

## 3.3 Drei Subsysteme — drei claude.md-Welten (L1)

Das Gesamtsystem hat zwei Engineering-Subsysteme, die unabhängig
voneinander entwickelt und jeweils mit einer eigenen Code-Basis
ausgestattet sind:

- **Subsystem A — WPT-Tracking-Demonstrator (Bodenseite).**
  9-Gimbal-Tisch-Demonstrator mit Kameratracking, AprilTag-
  Kalibrierung, Pointing-Regelung. Das ist die *Bodenseite* der
  Energieübertragung im Kleinmaßstab. `[claude.md WPT]`

- **Subsystem B — Bearbeitungsdrohne-Simulation (Drohnenseite).**
  Drake/pydrake-Modell der 170-kg-Drohne mit 100-kg-Kinematik
  inklusive Regelungsarchitektur, Massenausgleich, Endeffektor-
  Propellern und CAM-Feedforward. `[claude.md Drake] [config.yaml]
  [VALIDATION.md] [reglererweiterung.md]`

Die beiden Subsysteme adressieren komplementäre Fragen und sind
für SPRIND beide als Beleg "Kernteile sind validierbar
unterscheidbar" wertvoll.

## 3.4 Abgrenzung was WMAN nicht ist (L1)

Damit Missverständnisse später vermieden werden:

- **WMAN ist nicht** *aerial AM mit leichten Materialien* — Kunststoff
  oder Zementschaum sind keine industriell relevanten Strukturmaterialien.
  Mirko Kovač / Imperial machen das, das ist nicht unser Wettbewerb.
  `[Antragsformular] [past chat]`
- **WMAN ist nicht** *Drohne mit Saugnapf-Andocken*. ETH Zürich macht
  das (150 N Andocken). Aus unserer Sicht keine zukunftsfähige
  Architektur — konstruktiv aufwendig, einschränkend in
  Bauteilgeometrie und Zugänglichkeit. `[Antragsformular]`
- **WMAN ist nicht** *Hilfsenergie für Drohnen*. WPT existiert in der
  Forschung (DARPA POWER, NRL, LaserMotive), aber stets nur als
  Energiequelle für Standard-Drohnenmissionen. WMAN nutzt WPT zur
  Versorgung einer industriellen Fertigungsmaschine im Flug — das ist
  qualitativ etwas anderes. `[Recherche]`

\newpage
# 4 Hauptdrohne (Bezugszeichen 1)

## 4.1 Übersicht und Auslegungsgröße (L1)

Die Hauptdrohne ist ein **koaxialer Octocopter** mit einer MTOW von
**170 kg**, davon 70 kg Drohnenanteil und 100 kg
Bearbeitungskinematik. Sie ist als Werkzeugmaschine konzipiert,
nicht als klassischer Multikopter — die Drohne ist das mobile Bett
einer 5-Achs-Maschine. `[claude.md Drake]`

## 4.2 Mechanische Spezifikation (L2)

| Parameter | Wert | Quelle |
|---|---|---|
| MTOW | 170 kg | `[config.yaml]` |
| Drohnenmasse (ohne Kinematik) | 70 kg | `[config.yaml]` |
| davon Frame (CFK-Rohre) | 25 kg | `[config.yaml]` |
| davon Elektronik | 5 kg | `[config.yaml]` |
| davon Akku/Pufferspeicher | 30 kg | `[config.yaml]` |
| davon Motoren (8 × 1,2 kg) | 9,6 kg | `[config.yaml]` |
| Kinematikmasse | 100 kg | `[config.yaml]` |
| Plattformdurchmesser (Zentralkörper) | 0,400 m | `[config.yaml]` |
| Armradius (Mitte → Rotorachse) | 0,800 m | `[config.yaml]` |
| Armanzahl | 4 | `[config.yaml]` |
| Armwinkel | 0°, 90°, 180°, 270° | `[config.yaml]` |
| Armrohr-Material | CFK | `[config.yaml]` |
| Armrohr-Außendurchmesser | 30 mm | `[config.yaml]` |
| Armrohr-Wandstärke | 2 mm | `[config.yaml]` |

⊳ **Auslegungsentscheidung:** 4-Arm-Konfiguration mit koaxialen
Doppelmotoren statt 8-Arm-Stern. Vorteile: kompakte Bauweise,
giermomentneutral durch Gegenläufigkeit, Redundanz auf Einzelarmebene.
`[claude.md Drake]`

## 4.3 Antrieb (L2)

| Parameter | Wert | Quelle |
|---|---|---|
| Motoren gesamt | 8 (4 Arme × 2 koaxial) | `[config.yaml]` |
| Maximaler Schub pro Motor | 400 N | `[config.yaml]` |
| Koaxial-Effizienzfaktor | 0,85 | `[config.yaml]` |
| Maximaler Schub pro Arm | $400 \cdot 1{,}85 = 740$ N | `[config.yaml]` |
| Maximaler Schub gesamt | 4 × 740 = 2960 N | |
| Hover-Schub | 1667 N (m × g) | |
| **T/W-Verhältnis** | **1,78** | `[config.yaml]` |
| Hover-Auslastung pro Motor | 56 % | `[config.yaml]` |
| Propellerdurchmesser | 0,710 m | `[config.yaml]` |
| Vertikaler Abstand oberer/unterer Motor | 0,060 m | `[config.yaml]` |
| Motor-Zeitkonstante | 0,08 s | `[config.yaml]` |
| Reaktionsmoment pro N Schub ($k_q$) | 0,020 | `[config.yaml]` |

✓ **Kontrolle:** 4 Kontroll-DOF (Gesamtschub, Roll-, Nick-, Giermoment)
über die 4 Arm-Schübe. Das koaxiale Motorpaar pro Arm wird als ein
Aktuator behandelt: $F_\text{arm} = F_\text{oben}(1+\eta_\text{coax}) = F_\text{oben} \cdot 1{,}85$.
`[claude.md Drake]`

## 4.4 Hover-Leistungsbilanz (L3)

Die ideale Schwebeflugleistung folgt aus der Aktuator-Scheiben-Theorie
(Momentum Theory). Bei einer koaxialen Konfiguration wirken die zwei
übereinanderliegenden Propeller hydrodynamisch wie *eine* Aktuatorscheibe:

$$
A_\text{eff} = n_\text{Arme} \cdot \pi \left(\frac{D_\text{prop}}{2}\right)^2
= 4 \cdot \pi \cdot 0{,}355^2 = 1{,}58~\text{m}^2
$$

$$
P_\text{ideal} = \sqrt{\frac{T^3}{2\rho A_\text{eff}}}
= \sqrt{\frac{1667^3}{2 \cdot 1{,}225 \cdot 1{,}58}}
\approx 34{,}6~\text{kW}
$$

Mit realistischen Verlustfaktoren — Figure of Merit $\text{FoM} = 0{,}75$
(typisch für Multikopter-Propeller), Koaxialverlust $\eta_\text{coax} = 0{,}85$,
Motor-/ESC-Wirkungsgrad $\eta_\text{mot} = 0{,}82$ und einem Avionik-/
Bordnetz-Anteil von etwa 1 kW — ergibt sich eine elektrische
Hover-Leistung von:

$$
P_\text{el,hover} \approx \frac{P_\text{ideal}}{\text{FoM} \cdot \eta_\text{coax} \cdot \eta_\text{mot}} + 1~\text{kW}
\approx \mathbf{67~\text{kW}}
$$

✓ **Plausibilisierung über die Heavy-Lift-Faustformel** (150–250 W/kg
typisch für Multikopter): $170~\text{kg} \cdot 200~\text{W/kg} = 34~\text{kW}$
ideal, mit Verlustkette ~67 kW elektrisch — passt. `[neu, Berechnung]`

✗ **Korrigiert gegenüber `[claude.md Drake]`:** Dort steht
"P_hover_ideal ≈ 8.1 kW, bei 80% Effizienz ≈ 10 kW elektrisch" mit
$A = 8 \cdot \pi \cdot 0{,}355^2 = 3{,}17~\text{m}^2$. Diese Zahl ist
falsch: erstens geht in der Hover-Formel die *effektive* Aktuatorscheibe ein
(koaxial = nicht doppelt), zweitens stimmt die Leistungsrechnung selbst
nicht — aus der dort genannten Fläche von 3,17 m² folgt $P_\text{ideal}
\approx 24{,}4$ kW, nicht 8,1 kW. Die korrekten ~67 kW elektrisch sind
für die Energieauslegung relevant (siehe Kapitel 8). `[neu, Korrektur]`

## 4.5 Stromprofil im 100-V-Bus (L2)

Bei einem 100-V-DC-Bus zieht die Drohne im Hover dauerhaft etwa **670 A**.
Das ist groß, aber für Heavy-Lift-Drohnen üblich (Volocopter und
ähnliche arbeiten in derselben Größenordnung). Konsequenzen für die
Auslegung:

- Stromschienen mit großem Querschnitt (Cu-Bus oder dicke Litze)
- ESCs mit ≥ 400 A Spitzenleistung pro Arm (Spitzenstrom bei
  aggressiver Lageregelung)
- Sehr robuste Steckkontakte und Anti-Spark-Steckverbinder
- Pufferkondensator auf Bus-Ebene (kurze Stromspitzen abfangen)

⚠ **Zu klären:** Konkrete ESC-Wahl (Hersteller, Datenblatt). Das
Drake-Modell modelliert die Elektrik nur als Schubkommando, nicht als
elektrisches Subsystem.

## 4.6 Sensorik und Regelung der Drohne (L2)

Die Pose der Drohne wird **nicht direkt** gemessen (kein RTK-GPS, kein
Innenraum-Trackingsystem auf 10 µm Genauigkeit), sondern indirekt über
die externe Messung der TCP-Pose plus die Kinematik-Achsencoder
zurückgerechnet. Dieser Ansatz ist eine bewusste Designentscheidung
und nutzt die Tatsache, dass der TCP am Werkstück steht und dort gut
zugänglich gemessen werden kann (Lasertracker oder vergleichbar).
`[claude.md Drake]`

| Sensor | Auflösung | Update-Rate | Latenz |
|---|---|---|---|
| TCP-Pose extern (Lasertracker) | 10 µm | 200 Hz | 1 ms |
| Achs-Encoder | 0,1 µm | 4000 Hz | 0,25 ms |
| IMU (Gyro/Accel) | 0,01 °/s, 0,01 m/s² | 1000 Hz | 0,5 ms |
| Spindelstrom | — | 1000 Hz BW | 0,5 ms |

`[config.yaml]`

Die Drohnenpose ergibt sich indirekt:

$${}^W \mathbf{T}_D = {}^W \mathbf{T}_T \cdot \big({}^D \mathbf{T}_T(q)\big)^{-1}$$

mit ${}^W \mathbf{T}_T$ aus Lasertracker und $q$ aus den Achs-Encodern.
Der EKF fusioniert das mit IMU-Daten. `[claude.md Drake]`

Bandbreitenstaffelung der Regelung: `[config.yaml]`

| Schleife | Bandbreite | Update-Rate |
|---|---|---|
| Drohnen-Position | 2,5 Hz | 200 Hz (TCP-getrieben) |
| Drohnen-Lage (Attitude) | 15 Hz | 500 Hz |
| Kinematik-Servo (PT1) | ~32 Hz ($T_C = 5$ ms) | 4000 Hz (Ziel) |
| Spindelstrom-Beobachter | ~1 kHz | 1000 Hz |

⚠ **Versionsstand:** Im `[config.yaml]` steht die Controller-Rate für
den Kinematik-Servo aktuell auf 2000 Hz; in `[claude.md Drake]` ist
die Anhebung auf 4000 Hz (Beckhoff EtherCAT 250 µs Standard) als
Phase-2+-Entscheidung dokumentiert. Für die Wissensdatei gilt der
Zielzustand 4000 Hz. Die Drake-config wird beim nächsten Sweep
nachgezogen.

\newpage
# 5 Bearbeitungskinematik (Bezugszeichen 1.1)

## 5.1 Aufbau und Topologie (L1)

Unter der Drohne hängt eine **fünfachsige Bearbeitungskinematik** mit
drei Linearachsen (X, Y, Z) und zwei Rotationsachsen (RotX = A,
RotY = B). Die Linearachsen sind als spielfreie **Linear-Direkt-Antriebe**
(Beckhoff AL8000) ausgeführt; die Rotationsachsen als
Direktantriebe. `[claude.md Drake] [config.yaml]`

Die kinematische Kette von oben nach unten:

```
Drohne (Floating Base, 70 kg)
  └── Struktur + X-Schiene (50 kg, fest)
       └── X-Wagen + Y-Schiene (15 kg, bewegt in X)
            └── Y-Wagen + Z-Schiene (15 kg, bewegt in X+Y)
                 └── Z-Wagen + RotX-Lagerung (10 kg, in X+Y+Z)
                      └── RotY-Gehäuse (5 kg)
                           └── Spindel + Werkzeug (5 kg)
                                → TCP
```

`[claude.md Drake]`

## 5.2 Achsspezifikationen (L2)

| Achse | Typ | Verfahrweg | Bemerkung |
|---|---|---|---|
| X | Linear-Direkt | ±250 mm | Beckhoff AL8000 |
| Y | Linear-Direkt | ±250 mm | Beckhoff AL8000 |
| Z | Linear-Direkt | ±250 mm | Beckhoff AL8000 |
| RotX (A) | Rotativ | ±100° | Direktantrieb |
| RotY (B) | Rotativ | ±100° | Direktantrieb |

X und Y sind **orthogonal** angeordnet — ein Detail, das in frühen
Modellversionen häufig falsch implementiert wurde und in `[claude.md Drake]`
explizit als "häufiger Fehler" markiert ist.

| Linearmotor-Parameter | Wert |
|---|---|
| Hersteller | Beckhoff AL8000 (oder vergleichbar) |
| Dauerkraft | 200 N pro Achse `[claude.md Drake]` |
| Max. Beschleunigung | > 30 m/s² `[claude.md Drake]` |
| Max. Geschwindigkeit | bis 12 m/s `[claude.md Drake]` |
| Servo-Bandbreite (PT1) | ~32 Hz ($T_C = 5$ ms) `[config.yaml]` |
| Encoder-Auflösung | 0,1 µm `[config.yaml]` |
| Encoder-Update-Rate | 4000 Hz `[config.yaml]` |
| Controller-Update (Ziel) | 4000 Hz `[claude.md Drake]` |

⊳ **Auslegungsentscheidung Linearmotor statt Kugelgewindetrieb:**
spielfrei, verschleißfrei, höhere Dynamik, höhere Bandbreite (50–80 Hz
statt 30 Hz) — das ist ein wesentlicher Beitrag zur erreichbaren
TCP-Genauigkeit. `[claude.md Drake]`

## 5.3 Massenausgleich — Grundprinzip (L1)

Eine fliegende Werkzeugmaschine darf der Drohne keine
Reaktionskräfte aufzwingen, die diese mit ihren langsamen 2,5 Hz
Lageregelungs-Bandbreite nicht kompensieren kann. Deshalb hat **jede
Achse einen Massenausgleich**, der die Newton-3-Reaktionskraft am
Entstehungsort eliminiert: `[claude.md Drake] [config.yaml] [Sprachnachr.]`

**Linearachsen.** Pro Linearachse gibt es eine *Gegenmasse*, die sich
mit entgegengesetzter Beschleunigung bewegt: $m_1 a_1 + m_2 a_2 = 0$.
Mit der Massenteilungs-ratio $r = 0{,}5$ heißt das: die Achsmasse wird
50/50 zwischen Hauptkette und Gegenläufer aufgeteilt; beide haben den
gleichen Hub und die gleichen Reglerparameter. Die Gesamtmasse bleibt
konstant — Masse wird *geteilt*, nicht *addiert*. Nettokraft auf
die Drohne durch Achsbewegung = 0.

**Rotationsachsen.** Pro Rotationsachse gibt es eine *Schwungmasse*,
die mit entgegengesetzter Winkelbeschleunigung angetrieben wird:
$I_1 \dot\omega_1 + I_2 \dot\omega_2 = 0$. Damit wird das
Reaktionsmoment auf die Drohne eliminiert. Diese Schwungmassen
laufen mit einer Zeitkonstante von 1 ms ($\omega_n = 1000$ rad/s) —
fünfmal schneller als die Hauptservos und damit für jede praktische
Achsbewegung phasengetreu nachgeführt.

## 5.4 Massenausgleich — Auslegung (L3)

**Linear-Counter-Massen** (Baumstruktur, ratio = 0,5, scale = 1,0):
`[config.yaml]`

| Counter | Masse | Bewegt mit | Erläuterung |
|---|---|---|---|
| $m_{c,z}$ | 10,0 kg | y_carriage | halbe Z-Kette |
| $m_{c,y}$ | 27,5 kg | x_carriage | halbe Y-Kette + $m_{c,z}$ |
| $m_{c,x}$ | 62,5 kg | structure | halbe X-Kette + $m_{c,y}$ + $m_{c,z}$ |
| **Summe Counter** | **100 kg** | | |

Damit hat das **Gesamtsystem** mit Counter-Massen 210 kg statt 170 kg
und ein Schub-Gewichts-Verhältnis von $T/W = 1{,}44$. Das ist nach
wie vor ausreichend Reserve für Lageregelung und Manöver.
`[config.yaml]`

**Rotatorische Schwungmassen-Ausgleiche:**

| Achse | Effektives Trägheitsmoment | Counter-Trägheitsmoment | Counter-Zeitkonstante |
|---|---|---|---|
| RotX (A) | $I_\text{rotx,eff} = 0{,}09$ kg·m² | gleich groß, gegenläufig | $T_C = 1$ ms |
| RotY (B) | $I_\text{roty,eff} = 0{,}04$ kg·m² | gleich groß, gegenläufig | $T_C = 1$ ms |

`[config.yaml]`

⚠ **Zu verifizieren:** Konkrete konstruktive Auslegung der Schwungmassen
(Schwungrad-Radius 0,15 m als URDF-Parameter, aber reale Konstruktion
muss konkret werden — Material, Lagerung, Antrieb der Schwungmassen).
Aktuell als reine Modellgröße im Drake-System.

## 5.5 CoM-Zentrierung als Zusatzmechanismus (L2)

Über den Massenausgleich der einzelnen Achsen hinaus fliegt die Drohne
*aktiv* so, dass der **Gesamt-Schwerpunkt unter dem Schubzentrum bleibt**.
Damit reduziert sich das Kippmoment durch verschobene Achsen von etwa
209 Nm auf nahezu null — übrig bleibt nur das Bearbeitungs­kraftmoment,
das ohnehin durch die Tilthex-Propeller-Cluster (siehe Kapitel 7)
behandelt wird. `[claude.md Drake]`

Die Implementierung erfolgt über einen Feedforward-Pfad:

$$
\mathbf{x}_{D,\text{soll}} = -\frac{1}{m_\text{ges}} \sum_i m_i \mathbf{x}_i
$$

wobei $\mathbf{x}_i$ die aktuelle Position der einzelnen bewegten
Körper $i$ ist. Die Drohne fliegt also der Schwerpunktsverlagerung
nach. `[claude.md Drake]`

## 5.6 RotX/RotY als hochfrequente TCP-Kompensatoren (L3)

⊳ **Eine wichtige Phase-1-Entscheidung:** Die Rotationsachsen werden
nicht nur zur *Werkzeugausrichtung* eingesetzt, sondern zusätzlich als
**hochfrequente TCP-Positionskompensatoren**.

Hintergrund: Die Linearachsen X/Y erzeugen über Newton 3 spürbare
Reaktionskräfte auf die Drohne (auch mit Counter-Massen sind kleine
Restkräfte da). RotX/RotY dagegen erzeugen nur Mikro-Drehmomente
(~500× kleiner als die entsprechende X-Kraft) — sie sind
"newtonisch billig". `[claude.md Drake]`

Die Linearisierung für kleine Winkel:

$$
\delta\theta = -\delta x_\text{tcp} / L
$$

mit Hebelarmen $L_\text{roty} \approx 0{,}2$ m (RotY-Drehung erzeugt
TCP-Bewegung in X-Richtung) und $L_\text{rotx} \approx 0{,}325$ m
(RotX → Y). Für $|\delta\theta| < 5°$ ist der Linearisierungsfehler
< 0,4 %. `[claude.md Drake]`

⚠ **Phase-1-Beschränkung:** Diese Ausnutzung gilt streng nur für
2,5D-Taschenbearbeitung mit senkrechtem Werkzeug (RotX ≈ 0, RotY ≈ 0).
Für allgemeine 5-Achs-Bahnen muss das *vollständige Jacobi*
$\Delta q = J^{-1} \Delta x_\text{task}$ verwendet werden, damit
Position UND Orientierung korrekt bleiben. Andernfalls entstehen bei
geneigtem Werkzeug Orientierungsfehler proportional zum
Kompensationswinkel. → Phase-2-Implementierung. `[claude.md Drake]`

\newpage
# 6 DC-Resonanz-Prozessauslegung beim Fräsen

## 6.1 Kernidee (L1)

Beim Helix-Schaftfräsen wird die **resultierende Schnittkraft im
Werkzeug-Koordinatensystem zeitlich konstant** (DC), wenn die
Helix-Lag-Bedingung in einer Telescoping-Sum-Form erfüllt ist. Das
bedeutet: keine harmonischen Anteile in der Schnittkraft, keine
Anregung der Drohne im kritischen Frequenzfenster, keine Kraftpulse,
die dynamisch kompensiert werden müssten.

Diese Erkenntnis ist mathematisch streng formuliert und numerisch
verifiziert in der Sitzungs-Datei `wman_resonance_theorem.md`.
`[DC-Theorem]`

## 6.2 Theorem in Kurzform (L2)

Für einen Helix-Schaftfräser mit $z$ Schneiden, Helixwinkel $\beta$,
Werkzeugradius $R$, axialer Schnitttiefe $a_p$ und radialer Schnitttiefe
$a_e$ (mit zugehörigem Eingriffswinkelbereich $\varphi_\text{eng}$)
gilt: Die Schnittkraft ist DC, wenn der Helix-Lag-Winkel ein
ganzzahliges Vielfaches des Pitch-Winkels ist *und* der
Eingriffswinkel kleiner ist als der Helix-Lag-Winkel:

$$
\boxed{
\psi_\text{lag} = \frac{a_p \tan\beta}{R} = k \cdot \varphi_p,
\qquad k \in \mathbb{N}^+,
\qquad \varphi_\text{eng} \leq \psi_\text{lag}
}
$$

mit $\varphi_p = 2\pi/z$. `[DC-Theorem]`

## 6.3 Verifizierter Auslegungsfall (L3)

Aluminium-Schaftfräsen für AlSi10Mg-Substrate (typisch L-PBF-Druckteile),
$D = 10$ mm, $z = 6$ Schneiden, Standardwerkzeug $\beta = 50°$:

| Parameter | Wert |
|---|---|
| $\psi_\text{lag} = a_p \tan\beta / R$ | $4{,}4 \cdot \tan(50°) / 5 = 1{,}049$ rad |
| $\varphi_p = 2\pi / z$ | 1,047 rad |
| $\psi_\text{lag} / \varphi_p$ | 1,002 ≈ **k = 1** ✓ |
| $a_e = 0{,}205$ mm → $\varphi_\text{eng}$ | ≈ 0,287 rad |
| $\varphi_\text{eng} \leq \psi_\text{lag}$ | 0,287 ≤ 1,049 ✓ |
| Vorschub pro Zahn $f_z$ | 0,010 mm |
| Schnittgeschwindigkeit $v_c$ | 700 m/min |
| Drehzahl $n$ | 22.282 1/min |
| **Mittlere Kraft** $|\bar F|$ | **26,7 N** |
| **Ripple (1. Harmonische)** | **0,15 N** = **0,56 % von $\bar F$** |
| Zahn-Eingriffsfrequenz $f_t$ | 2228 Hz |

Das ist ein industriell sehr realistischer Prozess (HSM-Strategie für
Aluminium), der zugleich theorem-gerecht ausgelegt ist.
`[DC-Theorem]`

## 6.4 Auswirkung auf die Drohne (L3)

Die erste Harmonische der Schnittkraft hat eine Amplitude von 60 mN
bei einer Frequenz von 2228 Hz. Bei einer Drohnenmasse von 170 kg
ergibt das eine TCP-Auslenkung von:

$$
\Delta x = \frac{F_1}{m \omega^2}
= \frac{0{,}060}{170 \cdot (2\pi \cdot 2228)^2}
\approx 1{,}8 \cdot 10^{-12}~\text{m} = \mathbf{1{,}8~\text{pm}}
$$

Das ist *sub-atomar*. Praktisch heißt das: die Drohne sieht von der
DC-ausgelegten Schnittkraft *gar nichts*. Der harmonische Anteil ist
nicht reduziert — er ist *eliminiert*. `[DC-Theorem]`

## 6.5 Patentkern (L4)

Schutzgegenstand wäre eine **Verfahrensauslegung für Fräsprozesse**, die
für gegebene Werkzeuggeometrie ($D$, $z$, $\beta$) und gegebenes
Material die Schnittparameter ($a_p$, $a_e$, $f_z$, $v_c$) so wählt,
dass:

1. die Helix-Lag-Bedingung $\psi_\text{lag} = k \varphi_p$ erfüllt ist
   (Telescoping Sum, exakte Auslöschung der Harmonischen),
2. die Eingriffsbreite $\varphi_\text{eng} \leq \psi_\text{lag}$
   eingehalten wird, sodass die Telescoping Sum vollständig ist,
3. das resultierende Kraftspektrum in einem definierten Sinn DC ist.

⊕ **Wichtig:** Dieses Patent ist auch *ohne* Drohne wertvoll. Es kann
bei jedem Werkzeugmaschinenkontext eingesetzt werden, in dem
Harmonik-Reduktion gewünscht ist (Mikro­bearbeitung, Präzisionsteile,
schwingungsempfindliche Werkstücke). Es ist deshalb potenziell als
*eigenes Lizenz­geschäft* wertvoll. `[neu]`

⚠ **Patentlandschaft prüfen:** Variable-Helix-Werkzeuge sind bekannt
(Sandvik, Iscar — werden für Chatter-Suppression benutzt). Die
Telescoping-Sum-Bedingung mit dem Schluss "DC-Kraft bei geeigneter
$\varphi_\text{eng}$-Wahl" ist nach unserer Recherche neu. Ein
Patentanwalt sollte vor Anmeldung den Stand der Technik
(Altintas-Schule, Sandvik-Patente) prüfen.

## 6.6 Habilitationsbeitrag (L1)

Das DC-Theorem ist **der erste eigenständige wissenschaftliche
Beitrag** des Habilitations­vorhabens — analytisch hergeleitet,
numerisch verifiziert (Altintas-Modell mit $z \cdot 1000$ Stützstellen
über mindestens drei Werkzeug­umdrehungen), publikationsfähig in
*CIRP Annals*, *International Journal of Machine Tools and Manufacture*
oder vergleichbaren Top-Journalen. `[DC-Theorem]`

\newpage
# 7 Mehrebenen-Kraftkompensations-Kaskade

## 7.1 Kernidee (L1)

Eine fliegende Werkzeugmaschine kann industrielle Präzision nur
erreichen, wenn die Bearbeitungskräfte das fliegende System gar nicht
erst signifikant erreichen. Der Lösungsansatz ist eine **Kaskade aus
vier Ebenen** — jede Ebene reduziert die zur nächsten Ebene
durchgereichte Kraft um eine Größenordnung. `[Sprachnachr.] [claude.md Drake]`

## 7.2 Die vier Ebenen (L2)

**Ebene 1 — DC-Prozessauslegung** (Kapitel 6).
Der harmonische Anteil der Schnittkraft wird *durch die Wahl der
Schnittparameter* eliminiert. Die Drohne sieht keine
Anregungs­frequenzen aus dem Schneiden­eingriff. Übrig bleibt der
DC-Anteil $\bar F_\text{cut}$.

**Ebene 2 — Tilthex-Propeller-Cluster** (Bezugszeichen 1.4).
Sechs Propeller in einer 60°-Hexagonal­anordnung um die Werkzeug­achse,
mit Mischform-Tilt (kombiniert radiale und tangentiale Schub­komponenten),
montiert am Spindel­träger so nah wie konstruktiv möglich an den TCP.
Die Tilthex erzeugt eine **6D-Wrench-Kompensation** $\mathbf{W}_\text{aux}(t) =
-\mathbf{W}_\text{prozess}(t)$ direkt am Werkzeug­bereich. Das ist der
**Wrench-Kurzschluss am Entstehungs­ort**: Schnittkraft, Werkzeug-Spin-Moment
und gyroskopische Spindel­effekte entstehen und vergehen innerhalb eines
geschlossenen Aktuator-Mechanismus; die Drohnen­plattform sieht netto
null Wrench am Anflanschpunkt. Diese Ebene wird durch **Vorsteuerung**
angesteuert (CAM-Bahn ist bekannt → Eintauchzeitpunkt vorhersagbar →
Tilthex fährt vor *bevor* die Kraft kommt). Details zur Tilthex-Architektur
in Kapitel 7.3. `[Sprachnachr.] [claude.md Drake]`

**Ebene 3 — Massenausgleich der Kinematik** (Kapitel 5).
Die Bewegung der Linear- und Rotations­achsen erzeugt Reaktions­kräfte
und -momente auf die Drohne. Diese werden durch *paarweise Gegenmassen*
(linear) und *gegenläufige Schwung­massen* (rotativ) am Entstehungs­ort
eliminiert. Die Kinematik-Bewegung selbst trägt nichts mehr zur
Drohnen-Anregung bei.

**Ebene 4 — Drohnen-Lageregelung**.
Was an Restgrößen übrig bleibt — Modellungenauigkeiten der Vorsteuerung,
nicht modellierte Stoßstörungen, Wind­einflüsse — wird durch die
klassische Lage- und Positionsregelung der Drohne kompensiert. Diese
Ebene wirkt langsam (15 Hz Lage, 2,5 Hz Position) und ist *nicht* als
primärer Kraft­bewältigungs­pfad konzipiert. Sie ist Backup.

## 7.3 Konfiguration der Tilthex-Propeller-Cluster (L3)

### 7.3.1 Architektur-Überblick

Die Tilthex ist ein Cluster aus **sechs einzeln angesteuerten Propellern**,
angeordnet in einem regelmäßigen 60°-Hexagon um die Werkzeug­achse,
mit alternierender Drehrichtung CW/CCW und gekippten Schub­vektoren.
Sie ersetzt die im frühen Konzept vorgesehene 2-Propeller-Variante
und liefert **vollständige 6D-Wrench-Aktuierung** statt nur eines
einzelnen Schub­vektors.

Die Grund­anordnung ist aus der Forschung an omnidirektionalen Drohnen
bekannt (Voliro/ETH Zürich, Rashad et al. 2017, MOMAV). Die Architektur
selbst ist Stand der Technik — neuartig ist die spezifische Integration
in das WMAN-Gesamtsystem, insbesondere die Aufgaben­teilung mit den
weiteren Aktuator-Schichten (siehe 7.3.6).

### 7.3.2 Geometrie-Parameter

| Parameter | Symbol | Wert | Begründung |
|---|---|---|---|
| Anzahl Propeller | $n_p$ | 6 | Mindest­anzahl für vollen 6D-Rang plus Symmetrie |
| Anordnung | — | 60°-Hexagon | dreh­symmetrisch, ausgewogene Aktuierung |
| Radial-Abstand | $r$ | 230 mm (Lite) / 280 mm (Pro) | Mindest­abstand für Propeller­durch­messer plus Sicherheit |
| Tilt-Winkel | $\alpha$ | 45° | Optimum aus Schub-Effizienz vs. Wrench-Reichweite |
| Mischungs­winkel | $\gamma$ | 75° | 74 % tangential, 26 % radial — Optimum aus Phase-1-Studie |
| Dreh­richtungen | — | alternierend CW/CCW | Reaktions­moment-Bilanz im Bias-Betrieb |
| Reaktions­moment-Koeff. | $k_q$ | 15 mm | typisch für Cinelifter-Propeller |
| Anbringung | — | unten am z-Schlitten, mit X/Y/Z translatorisch mit­bewegt | so nah wie konstruktiv möglich am TCP, ohne mit RotX/RotY zu schwenken |

Der **Mischungs­winkel $\gamma$** parametrisiert die Tilt-Richtung jedes
Propellers als Linear­kombination aus radialer und tangentialer Kompo­nente:

$$\hat{n}_{k,\text{horiz}} = \cos(\gamma) \, \hat{r}_k + \sin(\gamma) \, \hat{t}_k$$

mit alternierendem Vorzeichen pro Propeller. Bei $\gamma = 0$ rein radialer
Tilt, bei $\gamma = 90°$ rein tangentialer Tilt. Reiner Radial-Tilt führt
zu sehr schwacher Spin-Aktuierung (Spin-Moment um Werkzeug­achse), reiner
Tangential-Tilt zu schwach asymmetrischer Wrench-Aktuierung. Das Optimum
liegt bei $\gamma \approx 75°$ — überwiegend tangential, mit kleiner
Radial-Komponente. `[Phase-1-Studie]`

### 7.3.3 Allocations-Matrix und Wrench-Aktuierung

Die Tilthex-Schubsollwerte werden über eine **Allocations-Matrix
$A_p \in \mathbb{R}^{6 \times 6}$** auf die sechs Propeller verteilt.
Spalte $k$ enthält den Wrench-Beitrag von Propeller $k$ pro Einheit Schub:

$$A_p[:,k] = \begin{pmatrix} \hat{n}_k \\ \mathbf{r}_k \times \hat{n}_k +
\sigma_k \, k_q \, \hat{n}_k \end{pmatrix}$$

mit $\hat{n}_k$ Schub-Richtung, $\mathbf{r}_k$ Propeller-Position relativ
zum Tilthex-Mittelpunkt, $\sigma_k = \pm 1$ Dreh­richtungs­vorzeichen.
Der zweite Term der unteren drei Zeilen ist der **Propeller-Reaktions­moment-
Beitrag** — Standard-Drei-Komponenten der Allocation (Hebelarm­moment plus
Reaktions­moment) gemeinsam.

**Bei den gewählten Parametern ergibt sich:**

| Singulärwert | Wert | Dominante Wrench-Richtung |
|---|---|---|
| $\sigma_1$ | 1.73 | $F_z$ — Vertikal­kraft |
| $\sigma_2 = \sigma_3$ | 1.22 | $F_x, F_y$ — Horizontal­kräfte |
| $\sigma_4$ | 0.36 | $M_z$ — Spin-Moment |
| $\sigma_5 = \sigma_6$ | 0.30 | $M_x, M_y$ — Quer­momente |

Konditions­zahl $\kappa = \sigma_1 / \sigma_6 = 5{,}78$. Alle sechs
Wrench-Komponenten erreichbar, mit ausgewogener Aktuierungs­stärke
zwischen Kräften und Momenten. `[Phase-2-Studie]`

### 7.3.4 Aktuierungs­modus — Variabler Pitch

Die Tilthex-Propeller verwenden **variable Blatt­verstellung**
(Variable-Pitch), nicht reine Drehzahl­modulation. Begründungen:

⊳ **Bidirektionaler Schub.** Die Allocations-Lösung enthält bei
unsymmetrischen Wrenches negative Schub­anteile für einzelne Propeller.
Mit Variable-Pitch ist bidirektionaler Schub direkt darstellbar; mit
Fixed-Pitch wäre eine Bias-Schub-Strategie nötig (alle Propeller laufen
mit konstantem Grund­schub, Modulation um diesen herum), die zusätzlich
~30 % der Schub­kapazität für die Vorhalt-Reserve verbraucht.

⊳ **Bandbreite.** Pitch-Modulation reagiert in 5–20 ms, Drehzahl-Modulation
50–100 ms (limitiert durch Propeller-Trägheit). Für die geplante
Wrench-Bandbreite >20 Hz ist Variable-Pitch praktisch zwingend.

⊳ **Stand der Technik.** Cyclic-Pitch ist seit Jahrzehnten Standard im
Helikopter-Bereich. Variable-Pitch-Multikopter sind etabliert (z. B.
Aerotenna, Curtis Youngblood Designs). Mechanische Komplexität ist
beherrschbar.

Die PT1-Zeitkonstante der Pitch-Modulation beträgt etwa **20 ms**, was
einer Bandbreite von **~8 Hz** entspricht. Höhere Frequenzen (>20 Hz)
werden durch die folgenden Aktuator-Schichten abgedeckt (siehe 7.3.6).

### 7.3.5 Zwei Konfigurationen — WMAN-Baukasten

Die Tilthex skaliert linear durch Wahl der Propeller-Klasse. Zwei
Standard­konfigurationen für unter­schied­liche Anwendungs­bereiche:

| Aspekt | **WMAN-Lite** | **WMAN-Pro** |
|---|---|---|
| Zielanwendung | Inspektion, Messen, leichtes Markieren, Indoor | Industrielle Bearbeitung, Outdoor mit Wind, Stahl-Fräsen |
| Propeller-Klasse | T-Motor F90 1300 KV mit Pitch-Mechanik | T-Motor MN4010 475 KV mit Pitch-Mechanik |
| Propeller-Durchmesser | 203 mm (8″) | 254 mm (10″) |
| Max Schub pro Propeller | ~25 N | ~70 N |
| Tilthex-Außendurchmesser | ~660 mm | ~760 mm |
| Schnittkraft-Range | bis ~15 N | bis ~50 N |
| Wind-Tauglichkeit (während Bearbeitung) | bis Bft 4 (~6 m/s) | bis Bft 6 (~12 m/s) |
| Träger­drohne-Mindest-Hover-Reserve | 25 kg | 80 kg |
| Reaktions­räder-Konfiguration | gleich (C2-Cluster, siehe Kap. 5) | gleich (C2-Cluster, siehe Kap. 5) |

Die mathematische Geometrie ($\alpha, \gamma$, Hexagonal-Anordnung,
alternierende Dreh­richtungen) ist in beiden Konfigurationen **identisch**.
Skaliert wird über Propeller-Klasse, Radial-Abstand (kollisions­frei) und
Energie­versorgung. Damit ist die Allocations-Logik geometrisch portabel
und der Baukasten-Anspruch technisch unterlegt.

### 7.3.6 Aufgaben­teilung im Frequenz­bereich — vier Aktuator-Schichten

Die Tilthex ist **nicht** der einzige Aktuator gegen Stör-Wrenches.
Die WMAN-Architektur verteilt die Wrench-Kompensation über vier
unterschiedliche Schichten mit jeweils passender Bandbreite:

| Frequenz­bereich | Aktuator | Aufgabe | Bandbreite |
|---|---|---|---|
| DC – 1 Hz | Trägerdrohne (Hauptmotoren) | DC-Wind, Hover, mittlere Lage | ~2 Hz Position, 15 Hz Lage |
| 1 – 20 Hz | **Tilthex-Cluster** | Wrench-Kompensation am Anflansch­punkt | ~8 Hz (Pitch-Mech.) |
| 20 – 200 Hz | Kinematik X/Y/Z/RV/RH | Position/Orientierung am TCP nachregeln | 100–200 Hz |
| > 200 Hz | Reaktions­räder (Kap. 5) | Transiente Drehmoment-Spitzen | begrenzt durch Servo |

Die **Bandbreite der WMAN-Kinematik** (100–200 Hz, Picum-bewährt) wird
hier zum entscheidenden Vorteil: Resi­dual­fehler nach Tilthex-Kompensation
werden durch die Achsen­bewegung am TCP weggeregelt. Die Drohne muss
keine hochfrequenten Bewegungen ausführen.

⊳ **Konsequenz für die Wind-Auslegung:** Wind ist überwiegend
DC (typisch 0,1–0,5 Hz dominante Frequenzen, Böen 0,5–2 Hz). Damit
trägt **die Drohne** den Haupt­anteil der Wind-Kompensation. Die Tilthex
muss nur die **hochfrequenten Wind-Spitzen** (Böen-Anteile über
DC-Mittel) abfangen — typisch 10–30 N. Das macht die Tilthex-Auslegung
deutlich entspannter.

### 7.3.7 Anbringungs-Geometrie — Geometrie-Optimierung als offener Punkt

Die Tilthex sollte **so nah wie konstruktiv möglich am TCP** sitzen,
um das Hebelarm-Moment der Schnitt­kraft klein zu halten. Quantitativ:
Pro 100 mm Hebelarm-Abstand wächst der erforderliche Propeller-Schub
um ~3–5 N (bei BART-Standard-Schnitt­kraft).

**Erste Iteration:** Anbringung am unteren Ende des z-Schlittens,
Hebelarm zum TCP ca. 150–200 mm.

**Offene Geometrie-Optimierungs-Frage:** Welche genaue Tilthex-Position
ist optimal? Die Antwort hängt vom Zusammen­spiel mit folgenden Faktoren ab:

- Schub­bedarf der Tilthex (sinkt mit kleinerem Hebelarm)
- Bauraum-Anforderungen am Spindel­träger
- Wechsel­wirkung mit der Werkzeug­wechsel-Schnittstelle
- Luft­ströme um die Bearbeitungs­stelle
- Vibrations­ent­kopplung Spindel ↔ Tilthex

Diese Optimierung ist Teil der Phase-3-Arbeiten und folgt der ersten
Code-Integration der Tilthex ins wman_opt-Modell. Siehe Kapitel 22.X
(Roadmap) für den Arbeitsplan.

### 7.3.8 Variante A des BART-Verifikationsversuchs

Im BART-Verifikationsversuch (Kapitel 22.8) wird eine **reduzierte
Variante mit zwei symmetrischen Propellern links/rechts am Spindel­träger**
verwendet. Diese 2-Propeller-Anordnung ist die einfachste Form der
Tilthex-Architektur — sie liefert nur einen Schub­vektor und ein Hebelarm-
Moment, aber keine Spin-Aktuierung. Für den eindimensionalen
X-Achs-Versuch reicht das aus.

Die 2-Propeller-Variante ist konzeptionell **eine Punkt­auswertung**
der allgemeinen Tilthex-Architektur ($n_p = 2$, $\gamma$ irrelevant
weil Symmetrie­ebene definiert ist). Damit ist der BART-Versuch
auch eine Validierung der Tilthex-Auslegungs­logik im einfachsten Fall.
`[Kap. 22.8]`

## 7.4 Kraftbilanz am TCP (L3)

Im körperfesten Koordinatensystem der Drohne lautet die Bilanz am TCP:

$$
\mathbf{F}_D(t) = \mathbf{F}_\text{cut}(t) + \mathbf{T}_\text{aux}(t)
+ \mathbf{F}_\text{grav,aux} + \mathbf{F}_\text{inertia}(t)
$$

Ziel der Regelung: $\mathbf{T}_\text{aux}(t) = -\mathbf{F}_\text{cut}(t)$
für alle $t$. Damit wird $\mathbf{F}_D = \mathbf{F}_\text{grav,aux} +
\mathbf{F}_\text{inertia}$, also nur die *unvermeidbaren* Eigenanteile
der Hilfsrotor-Einheit. `[past chat HHC]`

## 7.5 Dreistufiger CAM-Feedforward (L3)

Der **eigentliche Game-Changer** gegenüber allen anderen Aerial-Manipulation-
Systemen ist die Tatsache, dass bei Bearbeitung **die CAM-Bahn vorab
bekannt** ist. Wir wissen also *bevor* der Fräser ins Material eintritt,
*wann* genau er eintauchen wird, und *welche Kraft* dort entstehen wird.
`[claude.md Drake]`

| Stufe | Latenz | Quelle | Wirkung |
|---|---|---|---|
| Stufe 1 — prädiktiv | 10–100 ms VOR Kontakt | CAM-Bahn + Ist-Pose | H-Propeller fährt vor, *bevor* Kraft kommt |
| Stufe 2 — reaktiv-schnell | ~1 ms | Spindelstrom-Beobachter | korrigiert Modellfehler |
| Stufe 3 — reaktiv-langsam | > 10 ms | Pose-Feedback | reglt Drift aus |

Stufe 1 *eliminiert* die Beobachter-Verzögerung — sie ist die Antwort
auf die schwierige Tatsache, dass beim Werkzeugeintritt die Kraft in
~0,1 ms von 0 auf Maximum springt und kein realer Beobachter dieser
Sprungantwort folgen kann. `[claude.md Drake]`

## 7.6 Inertial End-Effector Hold (L2)

Für Stoßstörungen (kurze äußere Impulse auf die Drohne, etwa Wind-Böen
oder transiente Reaktions­spitzen, gegen die auch der Massenausgleich
nicht vollständig wirkt) gibt es einen weiteren Reglerblock: den
**Task-Space Pose Hold**. `[reglererweiterung.md]`

Idee: Die Referenz ist die *konstante TCP-Pose im Weltframe*. Aus der
gemessenen Drohnenpose wird die nötige Gegenbewegung der Kinematik
berechnet:

$${}^D \mathbf{T}_{T,\text{soll}}(t) = \big({}^W \mathbf{T}_D(t)\big)^{-1} \cdot {}^W \mathbf{T}_{T,\text{ref}}$$

Diese Gegenbewegung wird *additiv* auf die nominalen Sollwerte des
bestehenden Reglers gegeben. Frequenztrennung:

- **schnell** — Kinematik / EE-Hold-Kompensation
- **langsam** — Drohnen-Rückführung zur Hover-Nominalpose

Diese Frequenztrennung verhindert, dass die Drohne mit dem Hold-Regler
*kämpft*. `[reglererweiterung.md]`

## 7.7 Patentkern (L4)

Schutzgegenstand wäre die **Mehrebenen-Wrench-Kompensations-Kaskade
als Architektur** für fliegende Bearbeitungs­plattformen — also nicht
eine Einzelmaßnahme, sondern die spezifische Kombination:

1. **DC-Prozess­auslegung** (Schnitt­parameter-Wahl) als Ebene 1
2. **Tilthex-Cluster mit 6 Propellern in Mischform-Tilt** als
   Ebene 2 — speziell die Integration mit Variable-Pitch-Mechanik
   und die mathematische Allocation mit Reaktions­moment-Beimischung
3. **Paarweise Massen­ausgleiche und Reaktions­räder** an den
   Bewegungs­achsen als Ebene 3 (Kapitel 5)
4. **Bandbreiten-Aufgaben­teilung** zwischen Trägerdrohne (DC),
   Tilthex (1–20 Hz), Kinematik (20–200 Hz) und Reaktions­rädern (>200 Hz)
5. **CAM-prädiktiver Feedforward**, der die Vorsteuerung *vor* dem
   Krafteintrag aktiviert

Die einzelnen Komponenten sind teilweise Stand der Technik (Tilthex-
Architektur als solche aus der Drohnen-Manipulator-Forschung bekannt;
Reaktions­räder etabliert in der Raumfahrt; DC-Resonanz-Auslegung in
der CNC-Welt diskutiert). **Neuartig ist die spezifische Verschränkung
für die fliegende Bearbeitung**: die Frequenz-Bandbreiten-Aufteilung
auf vier Aktuator-Schichten, die Tilthex-Allocation mit explizit
modelliertem Reaktions­moment, und die CAM-prädiktive Vorsteuerung,
die alle Schichten koordiniert.

Es ist diese **Kaskade als Ganzes**, die das System überhaupt
arbeitsfähig macht — keine der Einzel­maßnahmen reicht allein.
`[neu, Phase-1/2-Studie]`

\newpage
# 8 Energiekette — Wireless Power Transfer (WPT)

## 8.1 Kernidee (L1)

Die Hauptdrohne wird **drahtlos mit elektrischer Leistung** versorgt:
ein bodengestützter Faserlaser (1064–1080 nm Yb-Faser) wird über eine
mehrachsige Pointing-Mechanik kontinuierlich auf einen
Receiver-Empfänger an der Drohne nachgeführt; ein **Laser Power
Converter (LPC)** wandelt die optische Leistung mit ~50 % Wirkungsgrad
in elektrischen Strom um, der über einen MPPT-DC/DC-Wandler in einen
gepufferten 100-V-DC-Bus eingespeist wird. `[past chat] [Recherche]
[Sprachnachr.]`

## 8.2 Topologie der Energiekette (L2)

```
   BODENSTATION (3)
   +-----------------------------------------+
   | Netzanschluss (3.4)                     |
   |    |                                    |
   |    v                                    |
   | Yb-Faserlaser (3.1)  1064–1080 nm       |
   |    |  η_WPE ≈ 40 %                      |
   |    v                                    |
   | Beam Expander (3.2)  10–20×             |
   |    |                                    |
   |    v                                    |
   | Pointing-Gimbal (3.3)                   |
   +-----|-----------------------------------+
         |
         | atmosphärischer Strahl
         | (1064 nm; η_atm ≈ 0,92 typ. Indoor/Halle)
         |
         v
   +----------------- HAUPTDROHNE (1) -------+
   | Receiver-Optik (5)  (Sammellinse,       |
   |    Apertur ⌀60 mm)                      |
   |    |  η_opt ≈ 0,95                      |
   |    v                                    |
   | LPC-Array (1.7)  Broadcom AFBR-POC506A6 |
   |    oder ISE-Custom                      |
   |    η_LPC ≈ 0,50–0,55 bei 1064 nm        |
   |    |                                    |
   |    v                                    |
   | DC/DC mit MPPT  η ≈ 0,95                |
   |    |                                    |
   |    v                                    |
   | Pufferakku / Supercap-Zwischenkreis     |
   |    (1.8)  500–1000 Wh als Transient-    |
   |    Buffer und Sicherheitsreserve        |
   |    |                                    |
   |    v                                    |
   |  100-V-DC-BUS  ============             |
   |    |        |          |       |        |
   |    v        v          v       v        |
   | BLDC/    Servomotor-  DC/DC   DC/DC    |
   | ESC      Treiber      24 V    5/3,3 V  |
   |    |        |          |       |        |
   | Haupt-   Kinematik   Avionik  Sensorik |
   | motoren  (1.1)        Computing         |
   | 8 ×      Druckkopf-                     |
   | Hover    Antrieb (1.6)                  |
   +-----------------------------------------+
```

`[Sprachnachr.] [past chat] [neu]`

## 8.3 Wellenlänge-Wahl 1064–1080 nm (L2)

⊳ **Auslegungsentscheidung:** Yb-Faserlaser bei 1064–1080 nm.
Begründung:

- Es ist die **breiteste industrielle Quellenbasis** weltweit. Geräte
  von 100 W bis 100 kW sind als Standardware verfügbar (IPG, Coherent,
  nLight, sowie chinesische Hersteller wie Raycus, MAX, MCWlaser).
  Chinesische 2-kW-Handschweißgeräte arbeiten bei
  1080 ± 10 nm. `[Recherche]`
- Es passt zu den **kommerziellen LPC-Chips** von Broadcom
  (AFBR-POC506A6, PT8-1070 nm, 55 % bei 18 W, 1000-h-Dauertest mit
  54,4 % Mittel — Datenblatt-Werte). `[Recherche]`
- Es passt zu den **deutschen Forschungspartnern**: Fraunhofer ISE
  (Dr. Helmers) hat für 1064 nm InGaAsP-Konverter im Programm, mit
  Spitzenwerten 53,6 % bei 1446 nm und 68,9 % bei 858 nm
  (GaAs/AlGaAs Rear-Heterojunction).
  `[Recherche]`
- Die **atmosphärische Transmission** bei 1064 nm in Hallenumgebung
  ist hoch (> 92 % über die relevanten 5–50 m).

## 8.4 LPC-Stand der Technik (L3)

| Hersteller / Quelle | Wellenlänge | Wirkungsgrad | Eigenschaften |
|---|---|---|---|
| **Broadcom AFBR-POC506A6** | 1064–1070 nm | **55 % bei 18 W** | InP-PT8 mit 8 InGaAsP-Subzellen, 10×10 mm, $V_\text{mpp} \approx 6$ V, $R_\text{mpp} \approx 2~\Omega$. **Kommerziell verfügbar.** Zertifiziert durch 1000-h-Dauerlauf (54,4 % Mittel) `[Photonics 2025, 12(5):406]` |
| **Fraunhofer ISE** (Helmers et al.) | 858 nm | **68,9 %** | GaAs/AlGaAs Rear-Heterojunction mit Photon Recycling — Forschungs-Höchstwert |
| Fraunhofer ISE / NRC / U Ottawa | 1446 nm | 53,6 % | InGaAsP, kürzlich publiziert (Cell Reports Physical Science 2025) |
| Fraunhofer ISE | 590 nm | 59 % | GaInP (Unterwasser-Anwendung, APL Photonics 2025) |
| AZUR Space, MH GoPower | div. | 30–50 % | weitere kommerzielle Quellen, geringerer Wirkungsgrad als Broadcom |

⊳ **Auslegungswert für WMAN: $\eta_\text{LPC} = 0{,}50$** — konservativ
und mit der kommerziell verfügbaren Broadcom-Zelle erreichbar.
Optimistischer 0,55 mit ISE-Custom-Chips wäre denkbar, ist aber kein
Auslegungsfundament.

## 8.5 Strategischer Kontakt — Fraunhofer ISE (L1)

⊕ **Wichtig für SPRIND:** Direkter Kontakt zu Dr. Henning Helmers
(Head of Department III-V Photovoltaics & Concentrator Technology,
Fraunhofer ISE Freiburg) besteht. Helmers leitet seit 2013 den
Bereich *Power-by-Light* am ISE — also exakt unsere Anwendung.
Telefonat hat stattgefunden (April 2026). Mögliche Rolle: assoziierter
Forschungspartner im SPRIND-Projekt mit Chip-Lieferung von
Custom-LPC-Designs. Das ist ein starkes Argument im Antrag und sollte
konkret in das Anhang-F-Team-Kapitel aufgenommen werden.
`[Sprachnachr.] [Recherche]`

## 8.6 Leistungsbilanz für 170 kg MTOW (L3)

| Position | Wert |
|---|---|
| Hover-Leistung elektrisch (Kapitel 4.4) | 67 kW |
| Bearbeitungskinematik (Servomotoren, Spitzen) | 1–3 kW |
| Druckkopf elektrisch (Wire-DED, Material­abhängig) | 0,3–2 kW |
| Bordnetz (Avionik, Computing, Sensorik) | ~1 kW |
| Reserve / Akku-Nachladung | ~5–10 kW |
| **Gesamt am Drohnen-DC-Ausgang** | **~70–100 kW elektrisch** |
| Optisch am LPC-Eingang (η_LPC = 0,50) | **~140–200 kW** |
| Bodenseitig vor Strahlführung (η_atm × η_opt ≈ 0,87) | **~160–230 kW optisch** |
| Wall-Plug-Anschlussleistung (η_WPE ≈ 0,40) | **~400–575 kW** |

⚠ **Das ist eine deutlich größere Größenordnung als die alte 40-kg-Studie**
(damals 6 kW Hover, 12 kW WPT-Strahl, 35 kW Anschluss). Mit 170 kg ist
WMAN energietechnisch in der **Großindustrieklasse** — nicht unmachbar,
aber eine ernsthafte Anlage. IPG hat 100-kW-Single-Mode-Faserlaser im
Programm; die Kombination zweier oder dreier 100-kW-Quellen ist
Stand der Technik.

## 8.7 Energie-Strategie — drei Optionen (L2)

⚠ **Strategische Auslegungsentscheidung — noch offen:**

**Option A — Volles WPT.**
~140–200 kW optisch dauerhaft auf der Drohne. Vollständige
WMAN-Vision realisiert. Bodenstation maximal aufwendig.

**Option B — Hybrid WPT + Akku.**
WPT versorgt den Hover-Mittelwert (~50 kW WPT optisch); ein größerer
Pufferakku auf der Drohne deckt Spitzen und Bearbeitungs­last ab. Akku
wird durch WPT zwischen Bearbeitungs­phasen nachgeladen. Bodenstation
kompakter, Drohne schwerer (Akku-Anteil größer). *Wahrscheinlich der
entspannteste Pfad für Phase 1.*

**Option C — Tethered + WPT-Backup.**
Elektrisches Kabel zum Boden für die Hauptenergie, WPT als Backup für
Bewegungsfreiheit. *Verletzt teilweise die WMAN-Vision* (kabellos),
ist aber für einen Hallendemonstrator pragmatisch und wird im
Antragsformular für Phase 3 explizit so vorgesehen
("zunächst kabelgebunden, dann WPT"). `[Antragsformular]`

⊳ **Vorschlag zur Diskussion (nicht final):**
Phase 1–2 nach Antragsformular bauen wir **kabelgebunden auf**
(Option C). Phase 3 ist die Migration zu WPT, vermutlich in
Hybrid-Form (Option B), weil das die Bodenstation pragmatisch hält und
trotzdem die *Kabellosigkeit* für die Demonstrator-Botschaft liefert.
Phase 4–5 zeigen vollwertiges WPT (Option A) als Demonstrator-Endbild.

## 8.8 Atmosphärische Sicherheits- und Effizienzbetrachtung (L2)

In einer typischen Werkhalle (kein Aerosol-belastetes Außenfeld) ist
die atmosphärische Transmission bei 1064 nm > 0,92 über 5–50 m
Reichweite. Im Außeneinsatz steigt die Variabilität durch
Wasserdampf, Aerosole und Schnee; das ist aber nur für die
Skalierungsstufen Brücke-im-Freien und später relevant.
`[Recherche]`

## 8.9 Patentkern WPT (L4)

Schutzgegenstand wäre das **verteilte Laser-Energieversorgungssystem
mit fail-safe Strahldivergenz**:

1. Mehrere parallele Laserquellen am Boden (Redundanz, höhere
   Gesamtleistung als von einer Einzelquelle möglich) `[past chat]`
2. Aktive Pointing-Gimbals pro Quelle, jeder folgt unabhängig dem
   Drohnen-Receiver
3. **Fail-safe Divergenz** als Kernsicherheitsmechanismus: solange das
   Tracking sauber auf das Receiver-Target zeigt, ist der Strahl
   kollimiert und energiedicht; sobald das Tracking abreißt, *divergiert
   der Strahl schnell* (Defokussierung), sodass die Leistungsdichte
   geometrisch unter das Risikoniveau fällt. Passive Sicherheit durch
   Strahlgeometrie statt durch aktiven Shutter. `[Sprachnachr.]`

\newpage
# 9 Versorgungsdrohne und Materialzufuhr (Bezugszeichen 2)

## 9.1 Kernidee (L1)

Die **Versorgungsdrohne (2)** ist ein kleinerer Quadcopter, der
seitlich außerhalb des Downwash der Hauptdrohne fliegt und über einen
**teleskopierbaren Materialrüssel (2.1)** Schweißdraht in den
Druckkopf der Hauptdrohne fördert. Die synchrone Drahtförderung
zwischen Versorgungs- und Hauptdrohne ist der Kern der mobilen
Materialnachversorgung. `[Sprachnachr.] [Bild Draufsicht]`

## 9.2 Geometrie und Anordnung (L2)

`[Bild Draufsicht] [Bild Seitenansicht]`

- Versorgungsdrohne fliegt **lateral** zur Hauptdrohne, *außerhalb* der
  Downwash-Säule der 8 Hauptmotoren — sonst würden die Strömungen
  beider Systeme miteinander interagieren und beide aus dem Gleichgewicht
  bringen
- Der **Rüssel (2.1)** ist *teleskopierbar* — Länge dynamisch an die
  Relativposition der beiden Drohnen anpassbar, sodass Bewegungen
  der Hauptdrohne nicht zu Spannungen am Anschlusspunkt führen
- Der Drahtdurchgang erfolgt **synchron**, d.h. die Drahtförderung
  in der Versorgungsdrohne ist mit der Drahtaufnahme im Druckkopf der
  Hauptdrohne mechanisch und regelungs­technisch gekoppelt
- Der **Anschluss am Druckkopf (1.6)** der Hauptdrohne erfolgt über
  einen flexiblen Übergang, der die letzte Bewegungs­toleranz aufnimmt

## 9.3 Massenüberlegung (L2)

⚠ **Zu klären (eigene Studie):** Konkrete Auslegung der
Versorgungsdrohne. Erste Plausibilisierung:

- Eine Drahtspule mit 1 mm Aluminium-Draht und 5 kg Material reicht
  für mehrere Stunden Bearbeitung (bei 0,2 kg/h Auftragsrate)
- Die Versorgungsdrohne selbst sollte **deutlich kleiner** sein als die
  Hauptdrohne, sonst dominiert ihre Komplexität die Demonstrator­logik
- Faustformel: ~25–35 kg MTOW für die Versorgungsdrohne reicht für
  Spule, Drahtfördermechanismus, Rüssel, eigene Energieversorgung
- Versorgungsdrohne hat *keine* Bearbeitungs­kinematik und keine
  Tilthex-Cluster. Sie ist eine *normale* schwere Lastdrohne,
  technologisch deutlich weniger ambitioniert als die Hauptdrohne

## 9.4 Energieversorgung der Versorgungsdrohne (L2)

⊳ **Vorschlag (zu diskutieren):** Die Versorgungsdrohne hat *einen
eigenen kleinen Akku* mit etwa 30–60 Minuten Autonomie und kann auf
einer Bodenladestation regelmäßig nachgeladen werden. Sie *braucht*
kein eigenes WPT, weil:

- Ihre Leistungsklasse ist klein (~5–8 kW Hover für 25 kg MTOW)
- Eine zweite WPT-Strecke verdoppelt die Bodenstation-Komplexität
- Ein Akku-Wechsel-Konzept (Ladevorgang am Boden, Wechsel im Schnellverfahren)
  ist klassisch und einfach
- Die Versorgungsdrohne fliegt phasenweise (nur wenn neuer Draht gebraucht
  wird) — sie muss nicht über die gesamte Bearbeitungszeit autonom
  in der Luft bleiben

Eventuelle WPT-Versorgung der Versorgungs­drohne wäre eine optionale
Zukunfts­erweiterung, kein Phase-1-Element.

## 9.5 Patentkern Versorgungsdrohne (L4)

Schutzgegenstand:

1. **Versorgungsdrohne mit teleskopierbarem Materialrüssel** für die
   kontinuierliche Materialzufuhr zu einer fliegenden Bearbeitungsdrohne
2. **Synchronisierte Drahtförderung** zwischen Versorgungs- und
   Bearbeitungsdrohne, sodass Drahtspannungen kontrolliert bleiben
3. **Aerodynamische Anordnung** seitlich, außerhalb des Downwash der
   Bearbeitungsdrohne, mit kompensatorischer Pose-Regelung beider
   Systeme

`[Sprachnachr.] [neu]`

⊕ **Erweiterungspotential:** In einer späteren Stufe könnte das
gleiche Prinzip auch für *andere Materialien* genutzt werden — Pulver
für Pulver-LMD, Hilfsstoffe (Schutzgas-Kartuschen), Werkzeugwechsel-
Module. Die Versorgungsdrohne ist konzeptionell ein **mobiler Materialdepot**.

\newpage

# 10 Lasersicherheit und regulatorische Architektur

## 10.1 Kernidee (L1)

Bei optischen Leistungen im Bereich von 100 kW + ist Lasersicherheit
keine optionale Beigabe, sondern Architekturentscheidung. Der
WMAN-Sicherheitsansatz beruht auf **passiver Strahlgeometrie**: solange
das Tracking auf den Receiver zeigt, ist der Strahl kollimiert und
hochleistungsfähig; sobald das Tracking gestört ist, *divergiert der
Strahl unmittelbar*, sodass die Leistungsdichte unterhalb des
Risikoniveaus fällt. Passive Sicherheit dominiert, aktive Shutter sind
Backup. `[Sprachnachr.]`

## 10.2 Mehrstufige Sicherheitsarchitektur (L2)

⚠ **Zu detaillieren (eigene Sitzung):** Ein vollständiges
Sicherheits­konzept mit Verriegelungs­matrix, Klassifizierung und
Zertifizierungspfad. Die folgende Liste ist die Skizze:

1. **Geometrische Sicherheit (passiv):** Strahldefokussierung bei
   Tracking-Fehler. Die Defokussierung erfolgt **mechanisch** über die
   Optik (Beam Expander-Stellung), nicht über Software-Befehle, sodass
   sie auch bei Software-Ausfall greift.
2. **Tracking-Verlust-Detektion:** mehrere unabhängige Sensorpfade
   (Lasertracker auf den Receiver, Stereo-Kamera-Tracking, AprilTag-
   Verifikation). Mehrheits­entscheidung schaltet bei Verlust.
3. **Aktive Shutter (sekundär):** schnelle mechanische Shutter im
   Strahlweg an der Bodenstation als Backup.
4. **Geofencing:** definierter Sicherheitsraum um den Bearbeitungsort,
   außerhalb dessen die Laser nicht aktiviert werden dürfen.
5. **Zoneneinteilung der Halle:** Bediener-Bereiche und Strahl-Bereiche
   räumlich getrennt, mit Lichtschranken / Türverriegelungen.
6. **Klassifizierung:** Das System ist als ganzes Klasse-4 (im
   Strahlweg) — entsprechende Schutzbrillen, Beschilderung, geschulte
   Bediener, Notfallschalter.

## 10.3 Regulatorische Begleiter (L1)

⚠ **Zu klären:** Frühzeitiger Kontakt zu Beratern. Die folgenden
Akteure sind im Antragsformular bereits genannt: `[Antragsformular]`

- **LZH** (Laser-Zentrum Hannover) — Lasersicherheit, lokale Nähe
- **TÜV** — Anlagen­zertifizierung
- **MPA** (Materialprüfanstalt) — Bauteilzertifizierung
- **EASA / Luftfahrtbundesamt** — Drohnen-Flugzulassung

⊳ **Auslegungsentscheidung:** Berater werden *früh* an Bord geholt,
sodass Zertifizierungs­anforderungen bereits in die Konstruktion
einfließen, statt am Ende als Korrekturschleife aufzutreten.
`[Antragsformular]`

\newpage
# 11 Patentcluster

## 11.1 Strategischer Rahmen (L1)

WMAN ist kein Einzelpatent, sondern eine **Patent-Familie**. Strategie:
breite IP-Landschaft mit harten Kernpatenten. Die Kernpatente decken
die Mechanismen ab, die das *eigentlich Neue* am System sind; die
Beiwerk-Patente decken konkrete Realisierungs­details ab.

**Wichtige Korrektur gegenüber älteren Patentskizzen:** Der von
einer früheren KI-Sitzung vorgeschlagene Patent-Punkt
"frequenzbasierte Entkopplung" als eigenständige Familie ist
**redundant** — er ist ein Aspekt der Mehrebenen-Kraftkompensation
und der mehrstufigen Regelung, nicht ein eigener Erfindungs­kern.
`[neu, Korrektur]`

Ebenso ist "Prozessauslegung für fliegendes Fräsen" *nicht* ein
nachrangiges Beiwerk, sondern das mathematisch sauberste und am
breitesten verwertbare Patent — siehe DC-Resonanz-Theorem
(Kapitel 6). `[neu, Korrektur]`

## 11.2 Patentfamilie 1 — Mehrebenen-Kraftkompensations-Kaskade

⊳ **Kernpatent.** Schutzgegenstand: Die *Architektur* aus DC-Prozess­auslegung
+ Endeffektor-Hilfsrotor + Massenausgleich der Achsen + CAM-prädiktivem
Feedforward + Drohnen-Backup-Regelung als Gesamtkomposition für
fliegende Bearbeitungsplattformen. Siehe Kapitel 7.

## 11.3 Patentfamilie 2 — DC-Resonanz-Prozessauslegung Fräsen

⊳ **Kernpatent.** Schutzgegenstand: Auslegungs­verfahren für
Helix-Schaftfräser unter der Helix-Lag-Bedingung
$\psi_\text{lag} = k \varphi_p$ mit Eingriffs­breite
$\varphi_\text{eng} \leq \psi_\text{lag}$, sodass die Schnittkraft
DC wird. **Auch ohne Drohne wertvoll** (Mikrobearbeitung, Präzisionsteile,
schwingungsempfindliche Werkstücke). Siehe Kapitel 6.

## 11.4 Patentfamilie 3 — Mehrstufige Regelungs­architektur

⊳ **Kernpatent.** Schutzgegenstand: Die kombinierte hierarchische
Regelung aus

- innerer schneller Achsservo-Schleife (4 kHz Encoder-Sampling,
  PT1-Servo, Beckhoff-EtherCAT-Standard)
- mittlerer Endeffektor-Pose-Regelung (Inertial End-Effector Hold im
  Task Space, ~50–100 Hz)
- äußerer langsamer Drohnenrückführung (15 Hz Lage, 2,5 Hz Position)
- prädiktivem CAM-Feedforward-Pfad

mit *expliziter Frequenztrennung* zur Vermeidung von Reglerkampf
zwischen den Schleifen. `[reglererweiterung.md] [config.yaml]`

## 11.5 Patentfamilie 4 — WPT mit fail-safe Strahldivergenz

⊳ **Kernpatent.** Schutzgegenstand: Mehrfachquellen-Laser-Energie­übertragung
mit aktivem Pointing-Tracking je Quelle und passiver Strahldivergenz-
Sicherheits­geometrie bei Tracking-Verlust. Siehe Kapitel 8.

## 11.6 Patentfamilie 5 — Versorgungsdrohne mit teleskopierbarem Rüssel

Schutzgegenstand: Materialzufuhr zur Bearbeitungs­drohne durch eine
zweite Drohne mit teleskopierbarem Materialrüssel und synchronisierter
Drahtförderung, mit aerodynamischer Anordnung außerhalb des Downwash
der Bearbeitungs­drohne. Siehe Kapitel 9.

## 11.7 Patentfamilie 6 — Lasertracker-basiertes Kalibrierverfahren

Schutzgegenstand: Ein Verfahren zur Online-Kalibrierung der
kinematischen Parameter (DH-Parameter) der Bearbeitungs­kinematik
*während des Flugs*, basierend auf der externen TCP-Pose-Messung
durch einen Lasertracker und Rückrechnung zur Drohnenpose. Damit
werden Fertigungs­toleranzen, thermische Dehnungen und mechanisches
Spiel laufend ausgeglichen. `[claude.md Drake]`

## 11.8 Reihenfolge der Anmeldungen (L1)

⊳ **Vorschlag zur Diskussion mit Patentanwalt:**

1. **Familie 1 (Kraftkompensations-Kaskade)** — zuerst, weil die
   gesamte WMAN-Idee davon abhängt
2. **Familie 2 (DC-Theorem)** — parallel, weil eigenständig wertvoll
   und früher Schutzbedarf
3. **Familie 3 (Regelungs­architektur)** — kurz danach, weil sie
   fast ein Bestandteil von Familie 1 ist, aber technisch eigenständig
   bleibt (Software-Implementierung)
4. **Familie 4 (WPT-Sicherheit)** — separat, weil andere Erfinder­gruppe
   möglich (ggf. zusammen mit Fraunhofer ISE, je nach Beitrag)
5. **Familien 5 und 6** — später, weniger zeitkritisch

⚠ **Vor jeder Anmeldung:** Stand-der-Technik-Recherche durch
Patentanwalt. Nichts wird ohne professionelle Prüfung eingereicht.

\newpage
# 12 Arbeits- und Finanzierungsplan

## 12.1 Stand und Auftrag (L1)

⚠ **Wichtige Lücke:** Ein detaillierter Arbeitsplan mit Arbeitspaketen,
Stage-Gates, Risikoregister und Personalplanung pro Phase **liegt
derzeit nicht in einer konsolidierten Form vor**. Der vorhandene
Stand ist:

- **Antragsformular** enthält die 5 Phasen mit Dauer und Budget pro
  Phase (siehe unten).
- **Frühere Sitzungen** enthalten Bruchstücke (Personal­kostenrechnung
  für einen 4-Drohnen-Vorgängerdemonstrator, eine 5-stufige Roadmap
  über 96 Monate — beide nicht direkt übertragbar).
- **In ChatGPT oder eigenen Notizen** existiert möglicherweise ein
  detaillierterer Plan, der nicht in den Claude-Chats vorhanden ist.

Dieses Kapitel ist deshalb als **Skelett mit Slots** angelegt. Es
wird in einer eigenen Arbeitssitzung gefüllt, sobald der Plan
konsolidiert ist.

## 12.2 Phasenplan laut Antragsformular (L2)

Aus `[Antragsformular]` direkt übernommen:

| Phase | Dauer | Budget | Inhalt | Stage-Gate |
|---|---|---|---|---|
| 1 | 6 Mo | 500 k€ | Detaillierte Auskonstruktion und simulative Validierung des Komplettsystems. Erste KI-Module für Trajektorienplanung und adaptive Regelung. | System validiert, Bestellfreigabe erteilt |
| 2 | 9 Mo | 1.200 k€ | Paralleler Aufbau der Teilsysteme: Flugplattform, Präzisionskinematik, WPT-Prüfstand, Tracking. KI-Regler mit realen Messdaten trainiert. | Spezifikation erfüllt, Simulation und Messung konsistent |
| 3 | 7 Mo | 700 k€ | Integration zum Gesamtsystem, zunächst kabelgebunden, dann WPT. Erste Fräs- und Druckversuche. Digital Twin entsteht. | TCP-Präzision im Flug, erste Prozessversuche erfolgreich |
| 4 | 9 Mo | 1.000 k€ | Größere Strukturen unter Laborbedingungen. WPT-Vollleistung. Werkstoffprüfung nach EN-Norm. | Reproduzierbare Qualität nachgewiesen |
| 5 | 9 Mo | 850 k€ | Demonstrationsbrücke unter Laborbedingungen, Aufbau in Berlin. | Technologiereife öffentlich demonstriert |
| **Gesamt** | **40 Mo** | **4.250 k€** | | |

## 12.3 Aufzubauender Detailplan pro Phase (L2)

Pro Phase soll später ausgefüllt werden:

**Arbeitspakete (typisch 3–6 pro Phase):**
- AP-Nummer, Titel, Dauer, federführender Partner
- Ziele und Lieferobjekte
- Schnittstellen zu anderen APs
- Konkrete Personentage / FTE pro Monat

**Personalplanung:**
- Welche Rollen werden wann wie viel eingesetzt
- Eigenes Personal vs. externe Dienstleister
- Beraterrollen (LZH, TÜV, MPA, ISE-Fraunhofer)

**Hardwarebeschaffung:**
- Was wird wann beschafft
- Kostenschätzung pro Position
- Lieferanten / Alternativen

**Stage-Gate-Definition:**
- Messbare Erfolgskriterien (TCP-Genauigkeit, Schubreserve, übertragene
  Leistung etc.)
- Dokumenten­liefer­objekte (Reports, Test-Protokolle, Demo-Videos)
- Ausstiegsoptionen, falls Gate nicht erreicht

**Risikoregister pro Phase:**
- Identifizierte Risiken
- Wahrscheinlichkeit × Auswirkung
- Gegenmaßnahmen
- Wer ist verantwortlich

⚠ **Diese Tabellen müssen gemeinsam ausgefüllt werden.** Etwa 1–2
Arbeitssitzungen mit Was vorgesehen.

## 12.4 Konsistenzcheck zum Gesamtbudget (L1)

⚠ **Plausibilitätscheck noch ausstehend:** Sind 4.250 k€ realistisch
für 40 Monate? Eine grobe Schätzung:

- Personal (Hauptkostenträger, ~60 % nach SPRIND-Faustformel) → ~2.550 k€
- Hardware (Drohnen, Sensorik, Laser, Optik) → ~850 k€
- Beratung, Reisen, Patente, Dokumentation → ~425 k€
- Puffer (10 %) → ~425 k€

Bei einem 5-Personen-Team über 40 Monate (also ~16 Person-Jahre) und
Vollkostensätzen von 150–180 k€/Person-Jahr ergibt sich ein
Personalanteil von 2.400–2.880 k€ — passt grob zur Schätzung.

Konkretere Berechnung erst nach Detailplanung pro Phase möglich.

\newpage
# 13 Habilitation und wissenschaftliche Veröffentlichungen

## 13.1 Strategische Einbettung (L1)

Parallel zum SPRIND-Antrag verfolgt Was das Ziel einer **Habilitation**.
WMAN liefert dafür mehrere ineinandergreifende wissenschaftliche
Beiträge, die in einer Habilitationsschrift gebündelt werden können.

⊳ **Auslegungsentscheidung:** Habilitation und SPRIND-Projekt teilen
sich die *gleiche* technische Substanz, aber haben **unterschiedliche
Erkenntnisinteressen**:

- **SPRIND-Antrag:** "Können wir das System bauen und industriell
  einsetzen?" → Pragmatische, ehrliche Sprache.
- **Habilitation:** "Welche generalisierbaren wissenschaftlichen Erkenntnisse
  fallen aus diesem System ab?" → Mathematisch saubere, theoriebezogene
  Sprache.

Beide ziehen ihre Inhalte aus dieser Wissensdatei.

## 13.2 Wissenschaftliche Beiträge — Kandidatenliste (L1)

In zunehmender Reife / Reihenfolge der Veröffentlichung:

1. **DC-Resonanz-Theorem** (Kapitel 6).
   Mathematisch fertig, numerisch verifiziert. Erste Veröffentlichung
   möglich noch in 2026. Zielzeitschrift: *CIRP Annals*, *International
   Journal of Machine Tools and Manufacture*.

2. **Mehrebenen-Kraftkompensations-Kaskade** (Kapitel 7).
   Modell + Simulation + Messung am Demonstrator. Veröffentlichung
   wahrscheinlich nach Phase 2/3. Zielzeitschrift: *Mechatronics*,
   *Control Engineering Practice*.

3. **Inertial End-Effector Hold im Task Space**
   (`reglererweiterung.md`). Detaillierte Reglerstruktur mit
   Beweis der Stabilität für die spezifische Hierarchie.
   Zielzeitschrift: *IEEE Transactions on Robotics*, *Automatica*.

4. **WPT-Energieübertragung mit fail-safe Strahldivergenz**
   (Kapitel 8). Eher applikationsorientiert, ggf. zusammen mit
   Fraunhofer ISE als Co-Autoren. Zielzeitschrift: *Optics Express*,
   *Applied Optics*.

5. **Aerial-Manufacturing-Konzeptarbeit** (Übersichtsartikel).
   Gegen Ende der Habilitation als integratives Werk. Zielzeitschrift:
   *Nature Machine Intelligence* (oder vergleichbar in Robotik).

⚠ **Zu klären:** Welcher Habilitations­ausschuss / welche Universität.
Das ist eine grundsätzlich andere Frage als der SPRIND-Antrag und
sollte nicht zeitlich verzahnt sein. Empfehlung: Habilitation als
*paralleles* Projekt anlegen, nicht als Vorbedingung für SPRIND.

## 13.3 Habilitations-Schriftform (L1)

Eine *kumulative Habilitation* aus 4–6 Erstautoren­publikationen plus
Synthese-Einleitung wäre die zeit­ökonomische Form. Eine *Monographie*
ist möglich, aber zeitaufwendiger und gerade in der Robotik unüblich
geworden. `[past chat]`

## 13.4 Hinweise von früheren Sitzungen (L1)

Aus Diskussionen zur Habilitation: `[past chat]`

- Den Demonstrator nicht als monolithisches "Drucken+Fräsen+Vermessen+
  WPT+Versorgung in einem Schritt" zeigen, sondern *gezielt einzelne
  Aussagen isolieren*. Jede Publikation hat eine klare Falsifikations­hypothese.
- Habilitation kann mit der bestehenden Picum-Kompetenz (mobile Bodenrobotik)
  als *fachlicher Hintergrund* arbeiten, soll aber das WMAN-Material als
  *neue eigenständige Forschungsleistung* präsentieren.

\newpage

# 14 Risikoregister

## 14.1 Methodik (L1)

Ein vollständiges Risikoregister ist **noch zu erstellen** — vermutlich
in einer eigenen Arbeitssitzung. Pro Risiko sollen erfasst werden:

- Beschreibung
- Wahrscheinlichkeit (1–5)
- Auswirkung (1–5)
- Score (W × A)
- Phase, in der das Risiko zuerst auftritt
- Gegenmaßnahmen (präventiv und korrektiv)
- Verantwortlicher

## 14.2 Identifizierte Risikofelder (L2)

Aus den vorliegenden Materialien lassen sich folgende Risikofelder
sammeln, die in das Register eingehen sollten:

**Technisch-physikalisch:**
- Regeneratives Rattern (Chatter) — Stabilitäts­karte zwingend.
  `[claude.md Drake]`
- Strukturelle Eigenfrequenzen der Drohnen­arme (~8–15 Hz, im
  Lageregelungs-Bandbereich!).
- Aerodynamische Kopplung Versorgungsdrohne ↔ Hauptdrohne
- Spanabfuhr durch Propeller-Downwash (Aluminium-Aufbauschneidenbildung).
  `[claude.md Drake]`
- Singularitäten der 5-Achs-Kinematik bei RotX/RotY nahe ±90°.
  `[claude.md Drake]`
- LPC-Wirkungsgrad-Drift bei Temperatur, Verschmutzung, Verschleiß.
- Atmosphärische Trübung im Außeneinsatz.

**Regelungstechnisch:**
- Servo↔Drohne Kopplung erzeugt Instabilitätsrisiko (Newton 3).
  `[claude.md Drake]`
- Sensorrauschen + Latenz bei Sensor­fusion.
- Reglerkampf bei nicht­abgestimmten Schleifen­bandbreiten.

**System / Integration:**
- Unbekannte-Unbekannte aus erstem Aufbau (Kabel, Lieferanten,
  Schnittstellen). `[Antragsformular]`
- Software­komplexität bei drei parallelen Reglerpfaden.

**Sicherheit / Regulatorik:**
- Drohnen-Flugzulassung (170 kg ist eine andere Liga als 25-kg-UAV).
  `[claude.md Drake DR-1]`
- Lasersicherheit Klasse 4 mit Personen in der Nähe.
- Bauteilzertifizierung der Brückenmonument-Struktur.

**Wirtschaftlich:**
- Personal­verfügbarkeit (Spezialisten Drohne+Werkzeugmaschine sind selten).
- Zeitliche Verzögerungen Lieferanten (Beckhoff, IPG, Broadcom/ISE-LPC).
- Kostenüber­schreitung bei Hardware-Iterationen.

**Strategisch:**
- Konkurrenz durch andere Aerial-Manufacturing-Gruppen (Kovač/Imperial,
  Nikolakopoulos/Luleå, ETH Zürich).
- Patentanmeldungen anderer Akteure vor unseren.
- Marktakzeptanz erste Anwendung (DB Netz: noch im Gesprächs­stadium).

⚠ **Auszufüllen:** Wahrscheinlichkeit × Auswirkung × Gegenmaßnahmen pro
Position.

\newpage
# 15 Wettbewerb und Stand der Technik

## 15.1 Direkte Vergleichsgruppen (L1)

Die direkteste Vergleichsgruppe sind Forschungs­teams, die an frei
fliegender Fertigung arbeiten:

- **Mirko Kovač** (Imperial College London / Empa-Konsortium mit UCL,
  Bath, Penn, Queen Mary, TUM, später EPFL). Aerial-AM mit Kunststoff
  und Zement­schaum aus dem Flug. *Ähnlichkeit:* Grundidee fliegender
  Fertigung. *Unterschied:* leichte Materialien, geringe Kräfte,
  Millimeter­genauigkeit — gegenüber unserer Metallpräzision. Nature
  2022, Science Robotics 2025 (das Framework, das selbst Energie­versorgung,
  Nutzlast und Präzision als ungelöste Hürden benennt).
  `[Antragsformular]`

- **George Nikolakopoulos** (Luleå University). Aerial 3D printing in
  Schaum, chunk-basierte Multi-UAV-Koordination. Ähnliches Forschungs­feld,
  ähnlich leichte Materialien.

- **Carnegie Mellon LLM-Drone**. Drohnen platzieren magnetische
  Bausteine. Diskreter Ansatz, wenig Übertragbar­keit auf Metall.

- **ETH Zürich**. Flugroboter mit Saugnapf-Andocken, Kräfte bis 150 N.
  *Wesentlicher Unterschied:* mechanisches Andocken — aus Picum-Sicht
  konstruktiv aufwendig, einschränkend in Bauteilgeometrie und
  Zugänglichkeit. Freies Schweben ist die schwierigere, aber richtige
  Lösung.

⊳ **Positionierungs-Kernsatz:** *Uns ist kein Unternehmen und keine
Forschungsgruppe bekannt, die frei fliegende Metallfertigung mit
industrieller Präzision systematisch verfolgt. Genau hier positioniert
sich WMAN.* `[Antragsformular]`

## 15.2 Indirekte Vergleichsgruppen (L1)

- **WPT-Systeme für Drohnen.** LaserMotive (Stalker UAV, 48 h Flugzeit,
  400 W über 1 km), US Naval Research Lab (1,6 kW über 1 km, 2022),
  PowerLight + DARPA POWER (kW-Klasse über 1,5 km, 2024–2025), DARPA
  POWER PRAD (800 W über 8,6 km, 2025). Alle versorgen Standard-Drohnen
  mit Standard-Mission, nicht eine Werkzeug­maschine im Flug.
  `[Recherche]`

- **Industrielle WPT-Forschung.** Fraunhofer ISE (Helmers et al.) als
  einer der weltweit führenden Akteure für LPC-Chip-Entwicklung. Direkter
  Kontakt vorhanden — möglicher SPRIND-Partner. `[Recherche]`

- **Aerial Manipulation generell.** Im DLR und an der ETH Zürich gibt
  es einen breiten Forschungsstrang zu Drohnen­manipulatoren. Diese
  arbeiten typisch mit Kräften unter 10 N und ohne Bearbeitungs­anspruch.

## 15.3 Drei Killersätze für Diskussionen mit Skeptikern (L1)

Zur internen Verwendung — wenn Experten in Diskussionen mit
Detaildebatten antreten: `[past chat]`

1. *"Gibt es ein Naturgesetz, das dagegen spricht? Nein? Dann ist es
   eine Frage von Budget, Zeit und Ingenieurarbeit."*

2. *"Beim mobilen Fräsroboter habe ich dasselbe gehört. Der ist heute
   bei TRL 9. Ich kenne diesen Film."*

3. *"Genau das ist Teil der Forschung. Wenn es schon gelöst wäre,
   bräuchten wir das Projekt nicht."*

Aus den 50 in einer früheren Sitzung gesammelten Experten­einwänden
zitiert *keiner ein Naturgesetz*. Alle 50 sind Engineering-,
Kosten-, Regulatorik- oder Vorstellungs­kraft-Einwände — und damit
durch Engineering, Geld, Regulatorik oder Zeit lösbar. `[past chat]`

\newpage

# 16 Erste Märkte und Anwendungen

## 16.1 Strategische Linie (L1)

Die Vision ist breit (siehe Kapitel 1.4 Skalierungslinie), aber für
SPRIND und Patente ist es entscheidend, die *erste* Anwendung sehr
konkret zu benennen — eine, an der man Entwicklungs­fortschritt
messen kann.

⊳ **Vorschlag erste Anwendung:** **In-situ-Reparatur und Aufarbeitung
von Bahnweichen** (DB Netz). Begründung:

- DB Netz hat 70.000 Weichen mit dokumentiertem Sanierungsstau.
  `[past chat]`
- Bundeseigene Infrastruktur — politisch maximal exponiert.
- Picum hat bereits **bestehende Gespräche** mit DB Netz.
  `[past chat]`
- Mobile Vor-Ort-Aufarbeitung passt perfekt zur WMAN-Idee.
- Das politische Großbudget ("500-Mrd-Sondervermögen Schiene") gibt
  Rückenwind.

## 16.2 Mittelfristige Anwendungen (L1)

- **Aerospace-Strukturreparatur** — Großbauteile in der Halle
- **Großbauteilfinishing** — Gussteile, Schweißkonstruktionen
- **AM-Nachbearbeitung** — Druckteile mit Stützstrukturen, die
  bodengebunden schwer erreichbar sind
- **Brücken- und Großstruktur­reparatur** — Bestand vor Ort

## 16.3 Langfristige Anwendungen (L1)

- **Offshore** (Windkraft, Plattformen)
- **Raumfahrt** (Orbital­fertigung, ISS-Außenarbeiten)
- **Mond / Mars** (in-situ Resource Utilization)

\newpage
# 17 Team und Kompetenzen

## 17.1 Stand und Auftrag (L1)

⚠ **Lücke:** Detaillierte Team-Aufstellung mit Lebensläufen,
Kompetenzbeschreibungen und Rollen­verteilungen ist **noch zu erarbeiten**.
Der Antragsformular-Text liefert die Eckdaten:

> *"Wir sind ein eingespieltes interdisziplinäres Team aus
> Wissenschaftlern, Ingenieuren und Praktikern mit Kompetenzen in
> Präzisions-Werkzeugmaschinenbau, Robotik, Regelungstechnik,
> Werkstoffkunde, Schwingungsdynamik und Softwarearchitektur."*
> `[Antragsformular]`

## 17.2 Tragende Personen (L1)

- **Was** — Founder, Geschäftsführer Picum, Dr.-Ing. Antragsteller WMAN
  - Doktorat in Werkzeugmaschinenbau / Mobile Robotik
  - 9 Jahre Picum, Aufbau zweier TRL-9-Systeme (BART und LISA)
  - WMAN-Konzeption, Patente, mathematische Grundlagen
  - Strategischer Lead, Forschung

⚠ **Zu ergänzen:** Co-Geschäftsführer Picum (operativer Lead Picum-
Bestandsgeschäft, sodass Was sich auf WMAN konzentrieren kann), das
WMAN-Engineering-Team, externe Berater.

## 17.3 Externe Berater (L1)

Aus `[Antragsformular]`:
- **LZH** (Laser-Zentrum Hannover) — Lasersicherheit
- **TÜV** — Anlagen­zertifizierung
- **MPA** — Bauteilzertifizierung
- ⊳ **Vorschlag:** Fraunhofer ISE (Dr. Helmers) — assoziierter
  Forschungspartner für LPC-Technologie

## 17.4 Kapazitäten, die noch fehlen (L1)

Aus `[Antragsformular]`:

> *"Wir benötigen Berater-Kapazitäten in drahtloser Leistungselektronik,
> optischer Auslegung sowie Sicherheit und Zertifizierung."*

⚠ **Zu klären:** Konkrete Personen / Institutionen für diese drei Bereiche.

\newpage

# 18 SPRIND-spezifische Argumentation

## 18.1 Warum gerade SPRIND? (L1)

Aus `[Antragsformular]`:

WMAN ist eine **capability-first-Innovation**: Mehrere offene
Kernfragen müssen *gleichzeitig* gelöst werden, um das Gesamtsystem
nutzbar zu machen. Schon ihre Beantwortung kann erste Märkte und
Spin-offs eröffnen.

- **Klassisches VC** scheidet aus, weil der breite Markteintritt für
  klassische Investoren zu weit in der Zukunft liegt und technologisch
  zu riskant ist.
- **Banken** scheiden aus wegen fehlender Besicherbar­keit.
- **Standardprogramme** (ZIM, KMU-innovativ, EU-Forschung) sind für
  einzelne Teilbausteine sinnvoll, aber für das Gesamt­vorhaben zu
  fragmentiert oder logisch nicht passend.
- **Eigenmittel­anforderungen und Vorfinanzierungs­pflichten** anderer
  Programme sind erheblich.

→ WMAN liegt **genau in der Lücke** zwischen industriell bewiesener Basis
und einer noch nicht klassisch finanzierbaren Sprung­innovation. Genau
diese Lücke ist die Daseins­berechtigung von SPRIND.

## 18.2 Was SPRIND außer Geld noch leisten kann (L1)

Aus `[Antragsformular]`:

1. **Regulatorische Türen öffnen** — Flugzulassung (EASA, LBA),
   Lasersicherheit (BG / DGUV / TÜV), Bauteilzertifizierung
2. **Kooperationen anbahnen** — Raumfahrt (ESA, DLR), Fraunhofer-Institute,
   Erstanwender wie DB Netz
3. **Sparring im Tech-Team** — Austausch mit anderen SPRIND-Projekten
4. **Öffentlichkeits­arbeit** — Reichweite öffnet Türen zu Medien, Politik,
   Talenten
5. **Signal-Effekt** — Anschluss­finanzierung privat wird leichter

## 18.3 Strukturelle Trennung (L1)

⊳ **Wichtig:** WMAN wird als **eigene Rechtseinheit** geführt, nicht
in Picum integriert. Lizenz­rechte zur bestehenden Picum für die
mobile Bodenkomponente sind vertraglich geregelt. Das vermeidet den
Verdacht, SPRIND-Mittel würden zur Quersubventionierung des bestehenden
Picum-Geschäfts genutzt. `[past chat]`

\newpage

# 19 Offene Fragen und nächste Schritte

## 19.1 Offene Auslegungsentscheidungen ⊳

- **Energie-Strategie** (Kapitel 8.7): Volles WPT vs. Hybrid vs.
  Tethered → Vorschlag im Skelett liegt vor, finale Entscheidung
  in eigener Sitzung.
- **Versorgungsdrohne — Energie­versorgung** (Kapitel 9.4): Akku
  mit Bodenladung vs. eigenes WPT.
- **Demonstrator vs. Brücken­monument**: ist der Demonstrator-Pfad
  in den Phasen 1–4 voll konsistent zum Brücken­monument-Endbild,
  oder gibt es Skalierungs­sprünge?

## 19.2 Offene Verifikationen ⚠

- **Drake-config-Update auf 4 kHz** Controller-Rate (Phase-2+ in
  `[claude.md Drake]` beschlossen, in `[config.yaml]` noch 2 kHz).
- **Konkrete konstruktive Auslegung der Schwungmassen** (Material,
  Lagerung, Antrieb) — aktuell nur Modellgrößen.
- **Konkrete ESC-Wahl** für 670 A Hover-Strom bei 100 V Bus.
- **Konkrete Auslegung der Versorgungs­drohne** (MTOW, Akku, Rüssel-
  Kinematik).
- **LPC-Array-Konfiguration** (wie viele Chips, parallel/seriell, MPP-
  Verschaltung, Kühlung).

## 19.3 Offene technische Detaillierungen ⊕

- **Lasersicherheits­architektur** — Verriegelungs­matrix, Klassifizierung,
  Zertifizierungspfad.
- **Risikoregister** — vollständig befüllen.
- **Detail-Arbeitsplan pro Phase** — APs, Personentage, Hardware,
  Stage-Gates.
- **Mathematische Anhänge** — Massenausgleich-Auslegung formal
  herleiten, Inertial-Hold-Reglerstabilität nachweisen.

## 19.4 Vorschlag für die nächsten Sitzungen (L1)

Reihenfolge nach Priorität für die SPRIND-Antragsreife:

1. **Elektrische Energiekette finalisieren** (Auslegungsoptionen
   entscheiden, LPC-Zahlen schärfen, Pufferkonzept festlegen)
2. **Massenauslegung der Impulskompensation mathematisch herleiten**
   (eigene Sitzung, fließt in mathematische Anhänge ein)
3. **Detail-Arbeitsplan pro Phase erstellen** (mit Stage-Gates, APs,
   Personalplanung)
4. **Risikoregister vollständig befüllen**
5. **Patentcluster mit Patentanwalt schärfen** (vor Anmeldungen
   Stand-der-Technik-Recherche)
6. **Lasersicherheits­architektur ausarbeiten**

\newpage

# 20 Quellenverzeichnis

## 20.1 Eigene Dokumente

- `wman_resonance_theorem.md` — DC-Resonanz-Theorem mit Beweis,
  Verifikation, sechs Abbildungen. Sitzung April 2026.
- `claude.md` (9-Gimbal-Demonstrator) — Aufgeladen 28.04.2026.
- `claude.md` (Drake-Simulationsprojekt Bearbeitungsdrohne) —
  Aufgeladen 28.04.2026, Stand 14.04.2026.
- `config.yaml` (Drake-Simulationsprojekt) — Aufgeladen 28.04.2026,
  Version 2.0 vom 14.04.2026.
- `VALIDATION.md` (Drake-Simulationsprojekt) — Aufgeladen 28.04.2026.
- `reglererweiterung.md` (Inertial-Hold-Regler) — Aufgeladen 28.04.2026.
- Arbeitsversion SPRIND-Antragsformular (`Arbeitsversion_Antragsformular.docx`)
  — Aufgeladen 28.04.2026.
- Renderings: `Gesamtsystem_Draufsicht.png`, `Gesamtsystem_Seitenansicht.png`,
  `Berlin_Monument.png` — Aufgeladen 28.04.2026.

## 20.2 Externe Publikationen (Auswahl)

LPC und WPT:

- *Photonics* 2025, 12(5), 406. doi:10.3390/photonics12050406.
  "55% Efficient High-Power Multijunction Photovoltaic Laser Power
  Converters for 1070 nm" — Broadcom AFBR-POC506A6.
- *Cell Reports Physical Science* 2025. "Multi-junction laser power
  converters exceeding 50 % efficiency in the short wavelength infrared"
  — Helmers, Hinzer et al., 53,6 % bei 1446 nm.
- *APL Photonics* 2025, 10(4):041304. "Rear-heterojunction GaInP laser
  power converter with 59 % monochromatic efficiency at 590 nm"
  — Helmers et al.
- *Physica Status Solidi RRL*. "68.9 % Efficient GaAs-Based Photonic
  Power Conversion Enabled by Photon Recycling and Optical Resonance"
  — Helmers et al.

Aerial Manufacturing:

- *Nature* 2022. "Aerial additive manufacturing with multiple
  autonomous robots" — Mirko Kovač et al.
- *Science Robotics* 2025. Aerial-AM-Framework — Kovač et al.

DC-Resonanz / Schnittkraftmodell:

- Altintas, Y. *Manufacturing Automation*. Cambridge University Press.

⚠ **Vollständige Quellenliste mit DOIs ist beim ersten Anhang-Schreiben
sauber zu kuratieren.** Die obige Liste enthält nur die explizit
referenzierten Quellen.

\newpage

# 21 Versionsgeschichte dieses Dokuments

| Datum | Version | Autor | Änderungen |
|---|---|---|---|
| 2026-04-28 | 0.1 | Claude (Sitzung Was) | Erstaufstellung des Skeletts: Header, Vorwort, Kapitel 1–20, Bezugszeichen­system, Quellenverzeichnis |

## 21.1 Wichtige Korrekturen gegenüber älteren Quellen

- ✗ **Hover-Leistung 10 kW** (in `[claude.md Drake]`, Zeile 433) — falsch.
  Korrekter Wert ✓ **~67 kW elektrisch** (Kapitel 4.4). Begründung:
  Aktuator-Scheibe für koaxial = 4 × Einzelfläche, nicht 8 × Einzelfläche;
  außerdem Rechen­fehler in der originalen Hover-Formel.
  Korrekturdatum: 28.04.2026.

- ✗ **Multimode-Faser zwischen LPC und Druckkopf** — gehört nicht ins
  aktuelle Konzept. War Teil eines früher diskutierten Cat's-Eye-
  Designs mit optischem Fertigungs­strahl, das verworfen wurde
  zugunsten der Architektur "Fertigungsenergie elektrisch über
  100-V-Bus". Korrekturdatum: 28.04.2026.

- ✗ **40-50 kg MTOW** (frühere Studie aus dem Razer-Blade-Chat,
  06.04.2026) — überholt. Aktuelle MTOW ✓ **170 kg** laut
  `[claude.md Drake] [config.yaml]`. Korrekturdatum: 28.04.2026.

- ✗ **Patentvorschlag "frequenzbasierte Entkopplung" als 3. Patent**
  (aus früherer ChatGPT-Sitzung) — redundant. Ist Aspekt der
  Mehrebenen-Kraftkompensations-Kaskade (Kapitel 7) bzw. der
  mehrstufigen Regelung (Kapitel 11.4). Nicht eigenständig anmelden.
  Korrekturdatum: 28.04.2026.

- ✗ **Patentvorschlag "Prozessauslegung für fliegendes Fräsen" als
  nachrangig** (aus früherer ChatGPT-Sitzung) — falsch eingeordnet.
  Das ist tatsächlich Patentfamilie 2 (DC-Resonanz-Theorem,
  Kapitel 6/11.3) und gehört zu den **Kernpatenten**, weil eigenständig
  wertvoll und mathematisch sauber. Korrekturdatum: 28.04.2026.
