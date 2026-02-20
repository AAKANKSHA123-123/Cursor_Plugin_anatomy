#!/usr/bin/env python3
"""
Optional SBFL helper - computes Ochiai-style suspiciousness from coverage.
Usage: python sbfl_helper.py <coverage_json>
"""

import json
import sys
import math


def ochiai(covered_failed, total_failed, covered_passed, total_passed):
    """Ochiai suspiciousness: higher = more suspicious."""
    if total_failed == 0:
        return 0
    denom = math.sqrt(total_failed * (covered_failed + covered_passed))
    if denom == 0:
        return 0
    return covered_failed / denom


def main():
    if len(sys.argv) < 2:
        print('Usage: python sbfl_helper.py <coverage_json>')
        sys.exit(1)
    with open(sys.argv[1]) as f:
        data = json.load(f)
    # Expects: {"lines": [{"line": N, "covered_failed": int, "covered_passed": int}], "total_failed": int, "total_passed": int}
    lines = data.get("lines", [])
    tf = data.get("total_failed", 1)
    tp = data.get("total_passed", 1)
    scores = []
    for L in lines:
        cf = L.get("covered_failed", 0)
        cp = L.get("covered_passed", 0)
        s = ochiai(cf, tf, cp, tp)
        scores.append((L.get("line", 0), L.get("file", "?"), s))
    scores.sort(key=lambda x: -x[2])
    for line, f, s in scores[:10]:
        print(f"{f}:{line}  suspiciousness={s:.4f}")


if __name__ == "__main__":
    main()
