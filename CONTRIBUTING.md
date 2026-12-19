# Contributing

This is a small kit and it should stay small. The most useful contribution is a report from a real install: what worked, what confused you, what broke.

## Reporting

[Open an issue](https://github.com/demonty3/second-brain-starter/issues) and say which system you are on (macOS, Linux, WSL), what you ran, and what the installer printed. Remove anything private from pasted output first.

## Changing the kit

1. Fork the repository and make your change on a branch.
2. Run the test. It installs into a throwaway home folder and touches nothing else:

```bash
bash tests/smoke.sh
```

3. If you changed what the installer does, add a check for it in `tests/smoke.sh` and a line in `CHANGELOG.md`.
4. Open a pull request that says what changed and why.

## What fits and what does not

- **Fits:** fixes, clearer wording, support for another system, a check the test is missing.
- **Probably does not fit:** a database, a vector store, a background service, or anything that sends data anywhere. The kit is plain files on purpose (see [how it works](docs/how-it-works.md)).
- **Starter notes** are lessons that transfer to almost anyone, with no personal or client detail. One fact per note, with its reason.

## Style

Plain words, short sentences, British spelling. A reader who has never used a terminal should be able to follow the readme.
