# VsCoding

Anleitung (`index.html`), wie VS Code mit dem **Material Icon Theme** und einem **Demo-Workspace** eingerichtet wird.

- `index.html` im Browser öffnen: Schritt für Schritt auf Deutsch.
- Schneller Weg: `skripte\vscode-einrichten.bat` doppelklicken. Die Konsole bleibt offen, damit man die Ausgabe sieht.

Das Skript installiert die Erweiterung, legt `D:\workspace\Claude_Wsp\demo-workspace` an, setzt `workbench.iconTheme` und öffnet den Ordner in VS Code.
## Branch-Namen

Branches heißen zweistufig `präfix/name`, klein geschrieben (`feat`, `fix`, `docs`, `chore`, `refactor`, `test`, `ci`, `hp840g6`). Geprüft vom lokalen Hook `.githooks/pre-push`; einrichten mit `tools\git_hooks_einrichten.bat`.
