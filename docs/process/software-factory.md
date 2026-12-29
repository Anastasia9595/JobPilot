# Software-Factory: vom Wunsch zum veröffentlichten Feature

1. **Anforderung** – `/anforderung <name>` führt das Gespräch und legt
   `docs/features/<name>/anforderung.md` nach der Vorlage `docs/templates/anforderung.md` an.
   Ich lese, ändere und setze dort `status: in-progress`.
2. **Tickets** – `/tickets <name>` macht daraus kleine GitHub-Issues (Label `feature:<name>`,
   Reihenfolge im Titel, eigene Kriterien je Ticket). Sie landen automatisch auf dem Board.
3. **Abarbeiten** – ein Ticket, ein Branch, ein Pull Request mit `Closes #<Nummer>`.
   Board: Backlog → Bereit → In Arbeit → Review → Fertig.
4. **Ticket-Check** – der Check `acceptance / ticket` verlangt `Closes #…` und alle
   Ticket-Kriterien im PR abgehakt. Das blockiert nur den einzelnen PR.
5. **Abnahme** – wenn alle Tickets zu sind, hake ich `docs/abnahme.md` und den Abschnitt
   „Abnahme“ der Anforderung ab und setze `status: release`.
6. **Veröffentlichen** – der Check `acceptance / release` (`tool/check_acceptance.sh`) schlägt
   fehl, solange bei einem Feature mit `status: release` ein Kästchen offen ist. Der
   Deploy-Workflow ruft dasselbe Skript vor dem Veröffentlichen auf.

Nichts Persönliches in Anforderungen oder Tickets: das Repo ist öffentlich.
