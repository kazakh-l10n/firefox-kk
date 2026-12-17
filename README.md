# Firefox Kazakh translation review

`original/` holds the Kazakh resource files exported by Pontoon for Firefox (`kk/firefox`). `source/` holds matching English files from Mozilla’s `firefox-l10n-source` main branch. Each directory preserves the Pontoon resource paths.

Fluent can parse Kazakh FTL on its own. Use the matching English file for linguistic review and translator notes. Match messages by resource path and Fluent ID. Review the value, attributes, variables, and select variants together. The English files come from Mozilla’s reference repository and can be ahead of Pontoon between syncs.

## Download

Run from this directory with Python 3.10 or later. Downloads are public.

```powershell
python download.py
python download.py --list --ftl-only
python download.py browser/browser/aboutDialog.ftl
```

The first command downloads every resource listed by Pontoon, including legacy formats. `--ftl-only` selects Fluent resources and `--no-source` skips English. Re-running fills in missing files. Use `--refresh` to replace existing copies. The resource list shows Pontoon’s unreviewed counts. To review existing pending suggestions, use the Unreviewed filter in [Pontoon’s Kazakh Firefox editor](https://pontoon.mozilla.org/kk/firefox/).

## Review and suggest changes

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe review.py show browser/browser/aboutDialog.ftl
Copy-Item original/browser/browser/aboutDialog.ftl aboutDialog.reviewed.ftl
```

Pass a Fluent ID after the resource path to show one message. Edit the copied file and preview the changed messages. A partial FTL containing only edited messages also works.

```powershell
.\.venv\Scripts\python.exe review.py suggest browser/browser/aboutDialog.ftl aboutDialog.reviewed.ftl
```

To submit, copy `.env.example` to `.env` and set `PONTOON_PAT` using a token from Pontoon Settings. Then repeat the preview command with `--send`. The API files edits as unreviewed suggestions and requires translator rights. An identical rejected translation can be restored to pending. The response shows accepted suggestions, failed quality checks, and unknown keys. Keep `.env` private.

[REST API and authentication](https://pontoon.mozilla.org/docs/dev/api/) · [Downloading translations](https://pontoon.mozilla.org/docs/localizer/translate/) · [Mozilla’s Firefox English reference](https://github.com/mozilla-l10n/firefox-l10n-source)
