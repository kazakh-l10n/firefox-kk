# Firefox Kazakh translation review

- Start in `translation/browser/`. Edit the Kazakh files in place and use the corresponding English files in `source/` as the reference, including translator comments.
- For Fluent (`.ftl`), use Python's `fluent.syntax` to match entries by relative path and ID. Review 50 matched entries per batch in path order and English source order within each file. Check values, attributes, and select variants together.
- Follow `../translate/data/locales/kk/rules.md` and `../translate/data/locales/kk/glossary.po`. Translate “Internet” as «Интернет», use «веб» where the meaning is specifically the Web, and use «мәселелерді шешу» for general troubleshooting, and use «адрес» for “address”.
- Preserve Fluent IDs, variables, markup, and LF line endings. Check that localized access keys occur in their labels. Parse the edited files and run `git diff --check -- translation/browser` before reporting the next entry.

Review checkpoint: entries 1–8,288 completed. All matched Fluent entries in `translation/browser/` have been reviewed against `source/browser/`.

DevTools review checkpoint: matched Fluent entries 1–1,259 completed. All matched Fluent entries in `translation/devtools/` have been reviewed against `source/devtools/`.

DevTools legacy review checkpoint: all 1,721 matched entries across 30 .properties files completed.
