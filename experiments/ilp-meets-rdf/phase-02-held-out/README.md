# Phase 2 · Held-out evaluation with Popper and NumSynth

This archive supports the Phase 2 held-out results in *ILP Meets RDF*. It contains the fixed Prolog partitions, the learned hypotheses and evaluator used in the experiments, and the corresponding saved evaluation logs. The copies of `test_exs.pl` here also supply the gold labels for the [RDFRules scoring archive](https://github.com/khrudkova/popper2rdf/tree/main/experiments/ilp-meets-rdf/phase-02-held-out).

| File in each dataset directory | Contents |
| --- | --- |
| `train_bk.pl`, `train_exs.pl` | Factual training partition and labeled examples for the reported split. The same files match the source used to construct the archived RDFRules training graph. |
| `bk.pl`, `test_exs.pl` | The background and labeled examples actually loaded for held-out scoring. The Zendo backgrounds include the arithmetic helpers used for Prolog evaluation. |
| `model.pl` | Saved hypothesis evaluated on the held-out partition. |
| `eval_results.json` | Original saved metrics and misclassifications. |

The Zendo inputs originate from the [NumSynth examples](https://github.com/celinehocquette/numsynth-aaai23/tree/main/numsynth/examples). The trains1 and IMDb3 inputs originate from the [Popper examples](https://github.com/logic-and-learning-lab/Popper/tree/v4.3.0/examples). The fixed partitions preserve the train and test examples and background facts used in Phase 2.

## Reproduce the reported scores

`evaluate.py` is the archived PySwip evaluator. Run it with Python and SWI-Prolog installed, plus the `pyswip` Python package. A verification run with SWI-Prolog 10.0.2 and PySwip 0.3.3 matched the saved classification counts. The command evaluates the saved models and leaves the training search outside its scope.

The evaluator appends a result record in each dataset directory. To keep the saved experiment logs intact, run it on a copy. From this archive directory:

```bash
scratch=$(mktemp -d)
cp -R datasets/. "$scratch/"
for dataset in numeric-zendo1 numeric-zendo2 trains1 imdb3; do
    python evaluate.py "$scratch/$dataset"
done
```

| Dataset | TP | FN | TN | FP | Precision | Recall | F1 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| numeric-zendo1 | 6 | 0 | 6 | 0 | 1.00 | 1.00 | 1.00 |
| numeric-zendo2 | 6 | 0 | 5 | 1 | 0.86 | 1.00 | 0.92 |
| trains1 | 79 | 0 | 122 | 0 | 1.00 | 1.00 | 1.00 |
| IMDb3 | 815 | 0 | 23,546 | 0 | 1.00 | 1.00 | 1.00 |
