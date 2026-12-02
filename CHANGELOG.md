# Changelog

## 3.1.0 / 2026-12-02

- Give equally frequent input trigrams the same rank, fixing an English sentence
  misclassified as Latin (#52). Detection scores and rankings can change for the
  same input.
- Correct ASCII trigram counts on TruffleRuby 40.1.

## 3.0.0 / 2026-10-20

### Breaking change: nine ISO output codes

- Normalized nine individual-language ISO outputs to CLDR macrolanguage aliases
  (#51): `swh → sw`, `ayr → ay`, `knc → kr`, `quz → qu`, `khk → mn`,
  `kng → kg`, `src → sc`, `uzn → uz`, and `als → sq`. This changes
  `Result#iso`, instance/class `language_iso`, and CLI output; callers comparing
  the previous codes must update those comparisons. Language names and detection
  scores are unchanged. Northern Uzbek and Uzbek now both return `uz`.

### Improvements

- Preserved the individual codes `quy`, `qug`, `koi`, and `min`, and documented
  the selected CLDR aliases and historical overrides used for ISO output.
- Added shared trigram indexes to speed up repeated detection over the full
  language set, without changing scores or rankings. First calls and restricted
  selections retain the original scan.
- Reduced text-processing allocations with rolling trigram windows, a combined
  script/letter-count pass, and an ASCII fast path. Cached restricted candidates
  and avoided sorting when only the winning language is requested.
- Added equivalence tests and reproducible benchmarks for
  [indexed scoring](benchmark/README.md) and
  [text processing](benchmark/long-inputs.md), including allocation and memory costs.

## 2.1.0 / 2026-09-05

- Added a fixed short-text preference for English, Chinese, Hindi, Spanish, and
  French: a 600-point trigram bonus through 10 letters, fading to zero at 50.
  Script routing, candidate restrictions, and minimum-length rules still apply.
- Replaced hard-coded ranges with Unicode script properties, recognizing
  uppercase Georgian, extended Greek, and supplementary Han letters.
- Combined Han and kana when detecting Japanese instead of misclassifying
  Han-heavy Japanese text as Chinese.
- Excluded digits, punctuation, and emoji from script votes and minimum-length
  counting, and treated them as trigram separators while preserving combining marks.
- Added regression coverage for short texts and Unicode handling. Short-text
  preferences are a heuristic; ambiguous fragments can still be misclassified.

## 2.0.1 / 2026-07-11

- Added a `whatlanguage` command-line executable that reads from files given as
  arguments (or stdin) and prints the ISO 639 code of the detected language, or
  `und` if undetermined. (#50, suggested by Keith Bennett)

## 2.0.0 / 2026-06-10

- Rewrote the detection engine from scratch. Bloom-filter dictionary lookups are
  replaced by a script router plus character-trigram out-of-place scoring (a pure-Ruby
  port of whatlang/Franc, public-domain UDHR-derived profiles).
- Expanded from 20 to 160+ languages across 20+ scripts.
- Removed the ~5 MB of binary `.lang` filter files and the wordlist corpus; the model
  is now a single ~220 KB JSON file. No dependencies beyond the standard library.
- Requires Ruby 3.0 or newer.
- Added `#detect`, `#ranked`, and `#score_hash` for callers that need result metadata
  or runner-up scores. `#scores` and `#process_text` remain as compatibility aliases.
- Added class-level convenience methods: `WhatLanguage.detect`, `.language`,
  `.language_iso`, `.ranked`, `.score_hash`, and `.languages`.
- Added `only:` for configured detectors, replacing positional language
  selection as the documented API.
- Removed the `String#language` and `String#language_iso` monkeypatch.
- Short shared-script fragments now return `nil` by default; pass `min_chars: 0`
  to preserve the previous best-effort behavior.
- Removed internals: `BloominSimple`, `BitField`, the filter-build scripts.

## 1.0.6 / 2016-01-28

- Minor test fixes and tweaks
- New release taking into account a handful of pull requests

## 1.0.5 / 2013-10-05

- Many more languages supported

## 1.0.4 / 2013-03-07

## 1.0.1 / 2008-08-22

- Public release
- Removed wordlists from distribution to reduce size

## 1.0.0 / 2007-07-02

- First version with pre-built English, French, and Spanish filters
