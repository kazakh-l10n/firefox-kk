# Firefox Kazakh translation review

`translation/` holds the Kazakh resource files exported by Pontoon for Firefox (`kk/firefox`). `source/` holds matching English files from Mozilla’s `firefox-l10n-source` main branch. Each directory preserves the Pontoon resource paths.

Fluent can parse Kazakh FTL on its own. Use the matching English file for linguistic review and translator notes. Match messages by resource path and Fluent ID. Review the value, attributes, variables, and select variants together. The English files come from Mozilla’s reference repository and can be ahead of Pontoon between syncs.

## Download

Run from this directory with Python 3.10 or later. Downloads are public.

```powershell
python download.py
python download.py --list --ftl-only
python download.py browser/browser/aboutDialog.ftl
```

The first command downloads every resource listed by Pontoon, including legacy formats. `--ftl-only` selects Fluent resources and `--no-source` skips English. Re-running fills in missing files. Use `--refresh` to replace existing copies. The resource list shows Pontoon’s unreviewed counts. To review existing pending suggestions, use the Unreviewed filter in [Pontoon’s Kazakh Firefox editor](https://pontoon.mozilla.org/kk/firefox/).

## Upload reviewed translations

Run in the terminal where `PONTOON_PAT` is set. Pass one or more resource paths to upload those files. To select files added or modified anywhere under `translation/`, use `--base` with the Git revision of the last Pontoon export. This includes both Fluent (`.ftl`) and legacy resources such as `.properties` and `.ini`. Add new files to Git so the comparison can see them. For the current review, the baseline is `0274558`.

```cmd
python -m pip install -r requirements.txt
python upload.py browser/browser/tabbrowser.ftl
python upload.py --base 0274558 --dry-run
python upload.py --base 0274558
```

Use `--commit REV` to select translation files added or modified by one commit and upload the versions stored in that commit. Merge commits are compared with their first parent. Include resource paths to upload only those files from the selected commit.

```cmd
python upload.py --commit 0ab76ce --dry-run
python upload.py --commit 0ab76ce
```

The script uploads the complete contents of each selected file. Pontoon requires translator rights and either replaces the current approved translation or approves a matching suggestion. This includes entries that changed in Pontoon after the local export. Each response reports updated entries, unchanged entries, and unknown keys.

The script appends one JSON record per upload attempt to `pontoon-upload.jsonl`, including the resource, UTC timestamp, HTTP status, and Pontoon's JSON response when available. Git ignores the log, and dry runs leave it alone.

If an upload stops, find the failed resource in the terminal output or the log. Reuse the same selection with `--resume-from` to retry that file and continue through the remaining files.

```cmd
python upload.py --base 0274558 --resume-from browser/browser/tabbrowser.ftl
```

[REST API and authentication](https://pontoon.mozilla.org/docs/dev/api/) · [Downloading translations](https://pontoon.mozilla.org/docs/localizer/translate/) · [Mozilla’s Firefox English reference](https://github.com/mozilla-l10n/firefox-l10n-source)
