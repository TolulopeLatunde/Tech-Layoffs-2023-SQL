# Technology layoffs | Data quality and transformation

This project cleans reported technology layoff data so dates, company details and counts can be used consistently in later analysis.

## Run locally
```sh
python -m pip install -r requirements.txt
python run.py
```
Run the current workflow in DuckDB using the CSV in the repository. The original MySQL work is also available.

## Method
Normalize text and dates, parse numeric fields, exclude invalid ranges and rows lacking both measures, and deduplicate normalized records. Missing industries remain unknown rather than being assigned arbitrarily. Report input and output counts. Exact duplicates are a pragmatic assumption, not proof of identical real-world events.

## Limitations
The file covers reported layoffs. Missing records, repeat reports and changes in coverage can affect comparisons. The source and its coverage remain unverified.
