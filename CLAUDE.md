# CLAUDE.md — project rules for Claude Code

This repo builds a Scandinavian route development dashboard (course Project 2).
The full plan is in `docs/SPEC.md`. Read it before any task and follow it exactly.

## How to work
- Do ONLY the step you are asked for. Do not start the next step.
- Keep each pipeline step in its own script in `pipeline/` (01_..., 02_..., ...).
- Each script reads from files and writes to files; it must run on its own with `python pipeline/NN_name.py`.
- After running a script, print a short summary (row counts, date ranges, key numbers) so the result can be checked.
- If something in the spec is unclear or the data doesn't match it, stop and ask instead of guessing.
- Never change `docs/SPEC.md` unless asked.

## Hard rules
- **Test set:** launches Jan 2022 – Sep 2023. Never load, look at or evaluate on it unless the prompt explicitly says "final test evaluation".
- **No leakage:** every feature must use only data from months strictly before the launch month.
- **Split by time, never randomly.**
- **Threshold from expected value**, never 0.5.
- **No paid services:** no SageMaker, EC2, RDS, NAT gateways, QuickSight or paid AI APIs. Site is static on S3 + CloudFront.
- No personal or synthetic data.

## Layout
```
docs/      SPEC.md, DATA_CARD.md, MODEL_CARD.md, BUILD_LOG.md
data/raw/  downloads (gitignored)
data/processed/  intermediate CSVs (gitignored)
pipeline/  numbered Python scripts
site/      index.html, app.js, style.css, data/*.json
```

## Style
- Python 3, pandas, numpy, scikit-learn, matplotlib. Keep code simple and commented.
- Site: one index.html with tabs, vanilla JavaScript, Chart.js from a CDN. No build tools.
