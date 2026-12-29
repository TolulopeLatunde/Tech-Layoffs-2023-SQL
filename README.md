# Technology layoffs | Data quality and transformation

Portfolio study of reported technology layoffs, not a complete census of employment losses.

## Run locally
```sh
python -m pip install -r requirements.txt
python run.py
```
The new DuckDB script reads the existing CSV without credentials. Original MySQL scripts and datasets are retained.

## Method
Normalize text and dates, parse numeric fields, exclude invalid ranges and rows lacking both measures, and deduplicate normalized records. Missing industries remain unknown rather than being assigned arbitrarily. Report input and output counts. Exact duplicates are a pragmatic assumption, not proof of identical real-world events.

## Limitations
Source provenance and completeness require verification. Reported layoffs are not a population-adjusted rate. Missing data, duplicate reporting and changing coverage can distort comparisons. No causal or current labour-market claims are made. Automated validation is configured; check workflow results.
