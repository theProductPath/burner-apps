# Healthcare Data Review — Example Burner App

A working Burner App built from the Healthcare sample dataset. Use this to see what a generated Burner App looks like and to test the generator against a real dataset.

## Files

- `Healthcare_Sample_Data.xlsx` — sample dataset (patients, providers, claims, facilities)
- `generator.py` — configured generator for this dataset. The engine it imports, `generator_base.py`, lives in `template/` — this example points at it rather than carrying a second copy.
- `healthcare_review.html` — generated Burner App (current: SMJ design system — rebuild for tPP pending)
- `run-demo.sh` — regenerates the app, then opens the dataset, the app, and the demo script in order
- `DEMO_SCRIPT.md` — walkthrough script for demos

## Regenerate

```bash
cd examples/healthcare
python3 generator.py Healthcare_Sample_Data.xlsx healthcare_review.html
```

Or run `./run-demo.sh`, which does the same rebuild and then opens everything in demo order.

## Status

Pre-generated HTML uses SMJ design system. Pending rebuild with tPP design system (Codey task).
