# Marketing-Material

Grafiken für Social Media und andere Kanäle. Der Ordner liegt bewusst
außerhalb von `public/`: Next.js liefert ihn nicht aus, und über
`.dockerignore` landet er auch nicht im Docker-Image. Zugriff nur über das
Repository.

## LinkedIn – OSS-Tech-Night (11.12.2026)

`linkedin/2026-12-oss-tech-night/` enthält sechs quadratische Motive, jeweils
als PNG zum Posten und als SVG zum Bearbeiten. Das Layout ist 1200 × 1200 px
groß; die PNGs sind in doppelter Auflösung gerendert (2400 × 2400 px, je etwa
0,7–1,1 MB), damit Schrift und Kanten auch auf hochauflösenden Bildschirmen
scharf sind.

| Datei                         | Inhalt                                                                                                                          |
| ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| `01-event`                    | Ankündigung des Events                                                                                                          |
| `02-talk-sebastian-bergmann`  | Talk „Finden ist billig, …“                                                                                                     |
| `03-talk-hendrik-ebbers`      | Talk „Open Governance“                                                                                                          |
| `04-talk-marc-ohm`            | Talk „Software Supply Chain …“                                                                                                  |
| `05-talk-sebastian-kawelke`   | Talk „Betroffen oder nicht?“                                                                                                    |
| `06-alle-talks`               | Alle Talks mit Speakern                                                                                                         |
| `06-alle-talks-gleichmaessig` | Variante zum Vergleich: Fotos oben bündig mit dem Namen; von Hand in Illustrator bearbeitet, `render.sh` überschreibt sie nicht |

### SVGs bearbeiten

Die SVGs bestehen aus echten Elementen: jede Textzeile ist ein eigenes
Textfeld, Flächen und Linien sind Rechtecke, Fotos sind maskierte Bilder.
Fotos, Logos und die Schrift sind eingebettet, jede Datei ist also für sich
vollständig. Figma, Illustrator und Inkscape nutzen für Text aber die
installierten Schriften: Für die Bearbeitung muss **Inter** installiert sein
(frei unter der SIL Open Font License, z. B. über Google Fonts).

Illustrator verwirft beim Öffnen Logos, die als SVG-Bild eingebettet sind
(alle Partnerlogos außer CCB). In `06-alle-talks-gleichmaessig` stehen sie
deshalb als Vektorpfade.

### Neu erzeugen

Die Motive entstehen aus `source/index.html`. Texte und Rollen stehen dort in
`EVENT` und `SPEAKERS`, die Partnerlogos in `PARTNERS`. Schriften und Fotos
kommen direkt aus `src/fonts/` und `public/`. Nach einer Änderung PNGs und SVGs
neu erzeugen mit:

```sh
marketing/linkedin/2026-12-oss-tech-night/source/render.sh
```

Dafür reichen Google Chrome und `perl`.

### Partnerlogos

Die Logos stehen auf Schwarz. Für L3montree, DevGuard und den Cyber Security
Cluster Bonn gibt es weiße Varianten in `public/`, PHPUnit funktioniert
unverändert. Für Open Elements, die Universität Bonn und Fraunhofer FKIE gibt
es nur Dateien mit dunkler Schrift; in `source/logos/` liegen Kopien davon, in
denen nur die Schrift weiß ist:

| Datei                            | Änderung gegenüber `public/`                                |
| -------------------------------- | ----------------------------------------------------------- |
| `open-elements-logo-light.svg`   | Schriftzug `#020144` → weiß, Bildzeichen unverändert        |
| `uni-bonn-logo-light.svg`        | weiße Hintergrundfläche entfernt, „UNIVERSITÄT“ grau → weiß |
| `fraunhofer-fkie-logo-light.svg` | Schriftzug „Fraunhofer FKIE“ schwarz → weiß, Zeichen grün   |

Liefern die Partner offizielle Negativ-Versionen, sollten sie diese Kopien
ersetzen.

### Gestaltungsregeln

- **Schrift:** drei Schriftschnitte, alle in Inter: `.t-large` (80 px, fett),
  `.t-medium` (44 px, fett) und `.t-small` (26 px, normal). Andere Regeln
  setzen nur Farben.
- **Uhrzeit:** als einzige Zeit steht „Start 18:00 Uhr“ auf den Motiven, im
  Band und unter „Wann und Wo?“.
- **Abstände:** `--margin` (56 px) ist der Rand ringsum, der Abstand zwischen
  den Spalten und senkrecht zwischen den Abschnitten (Band → Inhalt →
  Trennlinie → Logos). `--space-m` (32 px) gilt innen im Band, zwischen den
  Logos und vom Foto zum Namen, `--space-s` (16 px) innerhalb eines Blocks:
  vom Label zum Text und vom Namen zu den Rollen.
- **Talk-Motive:** Das Foto steht oben rechts und füllt die Höhe bis über
  Name und Rollen. Links verteilen sich „Tech-Talk“, Titel, Untertitel und
  „Wann und Wo?“ in gleichen Abständen über die Fotohöhe: „Tech-Talk“ beginnt
  auf der Oberkante des Fotos, „Wann und Wo?“ endet auf seiner Unterkante.
  Das Ticket schließt unten mit den Rollen ab. Wie groß die gleichen Abstände
  sind, hängt von der Textlänge ab (44–79 px). Maßstab ist das Foto bei drei
  Rollenzeilen: Sebastian Kawelke hat vier, deshalb ist sein Foto 38 px
  kürzer, „Wann und Wo?“ steht aber auf derselben Höhe wie in den anderen
  Motiven.
- **Pixelraster:** Zeilenhöhen (80/50/38 px), Abstände, Labelbreiten und
  Logogrößen sind ganze Pixel, damit keine Kante auf einem halben Pixel
  landet und weich wird.
- **Logozeile:** reicht genau von der linken bis zur rechten Kante von Band
  und Inhalt, mit gleichen Lücken.
- **Logos:** Jedes Logo ist auf seinen sichtbaren Bereich zugeschnitten
  (Leerraum in den Dateien steht in `PARTNERS` als `crop`), und die Größen
  sind optisch angeglichen: breite Logos werden flacher, schmale höher.
- **Ecken:** alle Elemente haben dieselbe Rundung wie das gelbe Band, 6 px
  (`--radius`).

Läuft ein Text über seine Spalte oder der Inhalt über die Seite, markiert die
Vorlage das rot, statt Schrift oder Abstände still zu verkleinern.

Die Speakerfotos in `public/` sind nur 400–600 px groß und werden im PNG auf
bis zu 1000 px Breite hochgerechnet; mit höher aufgelösten Originalen würden
sie schärfer.

Das Foto von Dr. Marc Ohm braucht den Bildnachweis „Universität Bonn,
© Max Waidhas“. Er steht nicht auf den Bildern, sondern gehört in den
Posttext zu den Motiven 04 und 06.
