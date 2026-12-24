# Homebrew tap for Titrate

[Titrate](https://github.com/invincible2511/titrate) gives your AI tools tested skills that load only when a task needs them.

```bash
brew install invincible2511/titrate/titrate
titrate            # guided setup
```

The formula is a thin launcher: it runs the [titrate-ai](https://pypi.org/project/titrate-ai/) release of the same version through [uv](https://docs.astral.sh/uv/), which Homebrew installs with it. Full guide: [invincible2511.github.io/titrate](https://invincible2511.github.io/titrate/).

A daily workflow moves it to each new titrate-ai release on PyPI, and commits only after installing and using it.

Issues belong in the [titrate repository](https://github.com/invincible2511/titrate/issues).
