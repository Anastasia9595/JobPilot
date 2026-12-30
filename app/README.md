# jobpilot

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Checks before every push

A Git hook scans the new commits for secrets with gitleaks, checks `dart format`, runs `flutter analyze`, the design token check and `flutter test` before each `git push`. If one fails, nothing is pushed. Enable it once per clone, from the repository root:

```
git config core.hooksPath .githooks
winget install gitleaks.gitleaks
```

Open a new terminal after installing gitleaks so it is found (Sourcetree too: restart it).

Skip it in an emergency with `git push --no-verify`; CI runs the same checks and blocks the merge anyway.
