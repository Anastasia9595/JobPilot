# Abnahmekriterien (gelten für jedes Feature)

Diese Liste gehört Anastasia. Ein Feature wird erst veröffentlicht, wenn alles hier und
im Abschnitt „Abnahme“ seiner `anforderung.md` abgehakt ist.

<!-- Platzhalter zum Anpassen: Punkte streichen, ergänzen, umformulieren. -->

## Allgemein
- [ ] Das Feature tut, was in der Anforderung unter „Umfang“ steht, und nicht mehr.
- [ ] Alle Tickets des Features sind geschlossen.
- [ ] CI ist grün (Analyse, Format, Tests, Token-Check, Secret-Scan).

## Design
- [ ] Nur Tokens für Farbe, Abstand, Radius, Schrift, Rahmen und Icon-Größe.
- [ ] Icons nur aus Material Design Icons über `AppIcon`.
- [ ] Leerzustände mit Grafik, Text und Action-Button.
- [ ] Sieht am Handy und am Desktop richtig aus.

## Sicherheit und Datenschutz
- [ ] Neue Tabellen haben `user_id` und Row Level Security, mit Test.
- [ ] Keine Schlüssel, Lebensläufe oder Zeugnisse im Repo.

## Von Hand geprüft
- [ ] Ich habe das Feature selbst durchgeklickt (Handy und Web).
