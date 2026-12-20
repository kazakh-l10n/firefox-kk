# Firefox Kazakh translation review

- Edit the Kazakh files in place and use the corresponding English files in `source/` as the reference, including translator comments.
- For Fluent (`.ftl`), use Python's `fluent.syntax` to match entries by relative path and ID. Review 50 matched entries per batch in path order and English source order within each file. Check values, attributes, and select variants together.
- Follow `../translate/data/locales/kk/rules.md` and `../translate/data/locales/kk/glossary.po`. Translate “Internet” as «Интернет», use «веб» where the meaning is specifically the Web, and use «мәселелерді шешу» for general troubleshooting, use «адрес» for “address”, use «курсор» for “cursor”, and use «қол жеткізу» for the verb “access”.
- Translate “remove” as «өшіру» and “disable” as «сөндіру».
- Preserve Fluent IDs, variables, markup, and LF line endings. Check that localized access keys occur in their labels. Parse the edited files and run `git diff --check -- translation/` before reporting the next entry.
