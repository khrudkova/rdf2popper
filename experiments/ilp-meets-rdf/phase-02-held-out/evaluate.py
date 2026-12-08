import argparse
import json
from pathlib import Path
from datetime import datetime
from pyswip import Prolog

def evaluate_popper_rule(experiment_folder, clear_history=False):
    prolog = Prolog()
    base_dir = Path(experiment_folder)
    json_path = base_dir / "eval_results.json"

    if clear_history:
        if json_path.is_file():
            json_path.unlink()  # Deletes the file
            print(f"[*] Cleared previous evaluation history in '{experiment_folder}'.")
        else:
            print(f"[*] No existing history found to clear in '{experiment_folder}'.")

    bk_path = (base_dir / "bk.pl").as_posix()
    test_exs_path = (base_dir / "test_exs.pl").as_posix()
    model_path = (base_dir / "model.pl").as_posix()

    model_lines = []
    try:
        with open(base_dir / "model.pl", "r", encoding="utf-8") as f:
            model_lines = [line.rstrip() for line in f if line.strip()]
    except Exception as e:
        print(f"Warning: Could not read model.pl text for logging: {e}")
        model_lines = ["Error reading model file."]

    # load files into Prolog
    try:
        prolog.consult(bk_path)
        prolog.consult(test_exs_path)
        prolog.consult(model_path)
    except Exception as e:
        print(f"Error loading Prolog files from {experiment_folder}: {e}")
        return

    # extract examples
    pos_examples = list(prolog.query("pos(Target)"))
    neg_examples = list(prolog.query("neg(Target)"))

    tp, fn, tn, fp = 0, 0, 0, 0
    false_negatives_list = []
    false_positives_list = []

    # evaluate positive examples
    for example in pos_examples:
        target_query = str(example["Target"])
        if isinstance(example["Target"], bytes):
            target_query = example["Target"].decode("utf-8")

        if list(prolog.query(target_query)):
            tp += 1
        else:
            fn += 1
            false_negatives_list.append(target_query)

    # evaluate negative examples
    for example in neg_examples:
        target_query = str(example["Target"])
        if isinstance(example["Target"], bytes):
            target_query = example["Target"].decode("utf-8")

        if not list(prolog.query(target_query)):
            tn += 1
        else:
            fp += 1
            false_positives_list.append(target_query)

    # metrics
    total_test_cases = len(pos_examples) + len(neg_examples)
    accuracy = (tp + tn) / total_test_cases if total_test_cases > 0 else 0.0
    precision = tp / (tp + fp) if (tp + fp) > 0 else 0.0
    recall = tp / (tp + fn) if (tp + fn) > 0 else 0.0
    f1_score = (2 * precision * recall) / (precision + recall) if (precision + recall) > 0 else 0.0

    # print results
    print(f"\n--- Classification Results for: {experiment_folder} ---")
    print(f"True Positives: {tp} | False Negatives: {fn}")
    print(f"True Negatives: {tn} | False Positives: {fp}")
    print(f"Accuracy:  {accuracy * 100:.2f}%")
    print(f"Precision: {precision * 100:.2f}%")
    print(f"Recall:    {recall * 100:.2f}%")
    print(f"F1 Score:  {f1_score * 100:.2f}%")

    # save results to JSON
    iso_timestamp = datetime.now().isoformat()
    json_path = base_dir / "eval_results.json"

    # prepare the new evaluation entry
    new_evaluation = {
        "timestamp": iso_timestamp,
        "experiment": experiment_folder,
        "model_code": model_lines,
        "metrics": {
            "TP": tp,
            "FN": fn,
            "TN": tn,
            "FP": fp,
            "Accuracy_%": round(accuracy * 100, 2),
            "Precision_%": round(precision * 100, 2),
            "Recall_%": round(recall * 100, 2),
            "F1_Score_%": round(f1_score * 100, 2)
        },
        "errors": {
            "false_negatives": false_negatives_list,
            "false_positives": false_positives_list
        }
    }

    evaluation_history = []
    if json_path.is_file():
        try:
            with open(json_path, "r", encoding="utf-8") as f:
                evaluation_history = json.load(f)
                if not isinstance(evaluation_history, list):
                    evaluation_history = []
        except json.JSONDecodeError:
            pass

    evaluation_history.append(new_evaluation)

    with open(json_path, "w", encoding="utf-8") as f:
        json.dump(evaluation_history, f, indent=4)

    print(f"\n[+] Results saved to: {json_path}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Evaluate a Popper ILP model and log it with results.")
    parser.add_argument(
        "folder",
        type=str,
        help="The folder containing the experiment files (bk.pl, test_exs.pl, model.pl)"
    )

    parser.add_argument(
        "--clear",
        action="store_true",
        help="Wipe the existing eval_results.json for this folder before running."
    )

    args = parser.parse_args()
    evaluate_popper_rule(args.folder, clear_history=args.clear)