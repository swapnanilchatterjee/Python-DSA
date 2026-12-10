param (
    [string]$Message = ""
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "Python-DSA Git Sync Utility" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor DarkGray

# Check Git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git is not installed or not in PATH." -ForegroundColor Red
    exit 1
}

# Ensure inside repo
$repoRoot = (git rev-parse --show-toplevel 2>$null).Trim()
if (-not $repoRoot) {
    Write-Host "Not inside a git repository." -ForegroundColor Red
    exit 1
}

# Step 1: Scan Python files, auto-label unlabeled ones, and update README.md
$pythonCmd = $null
if (Get-Command python -ErrorAction SilentlyContinue) {
    $pythonCmd = "python"
} elseif (Get-Command py -ErrorAction SilentlyContinue) {
    $pythonCmd = "py"
}

if ($pythonCmd) {
    Write-Host "Scanning .py files for labels and README sync..." -ForegroundColor Cyan
    $pyScript = @'
import ast
import os
import re
import sys

repo_root = sys.argv[1]
readme_path = os.path.join(repo_root, "README.md")

def title_from_filename(filename):
    base = os.path.splitext(filename)[0]
    words = re.split(r"[_\-]+", base)
    return " ".join(w.capitalize() if not w.isupper() else w for w in words if w)

def analyze_code(source, filename):
    problem = title_from_filename(filename)
    category = "Algorithms"
    time_c = "O(n)"
    space_c = "O(1)"
    approach_parts = []

    try:
        tree = ast.parse(source)
    except SyntaxError:
        return problem, category, time_c, space_c, f"Solution implemented in {filename}."

    func_names = {node.name for node in ast.walk(tree) if isinstance(node, ast.FunctionDef)}
    has_recursion = False
    max_loop_depth = 0

    def walk_depth(node, depth):
        nonlocal max_loop_depth, has_recursion
        if isinstance(node, (ast.For, ast.While)):
            depth += 1
            if depth > max_loop_depth:
                max_loop_depth = depth
        if isinstance(node, ast.FunctionDef):
            for sub in ast.walk(node):
                if isinstance(sub, ast.Call) and isinstance(sub.func, ast.Name) and sub.func.id == node.name:
                    has_recursion = True
        for child in ast.iter_child_nodes(node):
            walk_depth(child, depth)

    walk_depth(tree, 0)

    src_lower = source.lower()
    uses_set_or_dict = any(
        isinstance(n, (ast.Set, ast.Dict, ast.SetComp, ast.DictComp))
        or (isinstance(n, ast.Call) and isinstance(n.func, ast.Name) and n.func.id in ("set", "dict"))
        for n in ast.walk(tree)
    )
    uses_list_alloc = any(
        isinstance(n, (ast.ListComp))
        or (isinstance(n, ast.BinOp) and isinstance(n.op, ast.Mult) and isinstance(n.left, ast.List))
        for n in ast.walk(tree)
    )
    uses_sort = "sort(" in src_lower or "sorted(" in src_lower
    uses_heap = "heapq" in src_lower
    uses_deque = "deque" in src_lower
    uses_binary_search = ("mid" in src_lower and ("// 2" in source or "//2" in source or ">> 1" in source))
    uses_two_pointers = (
        ("left" in src_lower and "right" in src_lower)
        or ("low" in src_lower and "high" in src_lower)
    )
    uses_2d = bool(re.search(r"\[\w+\]\[\w+\]", source))
    uses_dp = "dp" in src_lower or "memo" in src_lower

    if uses_binary_search:
        category = "Searching / Binary Search"
        time_c = "O(log n)"
        space_c = "O(1)"
        approach_parts.append("Binary search halving the search space each iteration.")
    elif max_loop_depth >= 2:
        if uses_2d or uses_dp:
            category = "2D Dynamic Programming / Matrix"
            time_c = "O(m * n)"
            space_c = "O(m * n)" if uses_list_alloc else "O(n)"
            approach_parts.append("Nested traversal over 2D grid/DP states.")
        else:
            category = "Arrays / Brute Force"
            time_c = "O(n^2)"
            space_c = "O(1)"
            approach_parts.append("Nested loop evaluation over element pairs/subarrays.")
    elif uses_heap:
        category = "Heap / Priority Queue"
        time_c = "O(n log n)"
        space_c = "O(n)"
        approach_parts.append("Priority queue (heapq) based processing.")
    elif uses_deque:
        category = "Queue / BFS"
        time_c = "O(n)"
        space_c = "O(n)"
        approach_parts.append("Deque-based traversal or sliding window.")
    elif uses_two_pointers and max_loop_depth == 1:
        category = "Arrays / Two Pointers"
        time_c = "O(n)"
        space_c = "O(1)"
        approach_parts.append("Two-pointer scan converging from both ends or sliding window.")
    elif uses_set_or_dict:
        category = "Arrays / Hashing"
        time_c = "O(n)" if max_loop_depth >= 1 else "O(1)"
        space_c = "O(n)"
        approach_parts.append("Hash-based lookup using set/dictionary for O(1) average access.")
    elif has_recursion:
        category = "Recursion / Backtracking"
        time_c = "O(2^n)" if not uses_dp else "O(n)"
        space_c = "O(n)"
        approach_parts.append("Recursive decomposition" + (" with memoization." if uses_dp else "."))
    elif uses_sort:
        category = "Sorting / Greedy"
        time_c = "O(n log n)"
        space_c = "O(1)"
        approach_parts.append("Sorting followed by linear scan.")
    elif max_loop_depth == 1:
        if uses_dp:
            category = "1D Dynamic Programming"
            time_c = "O(n)"
            space_c = "O(n)" if uses_list_alloc else "O(1)"
            approach_parts.append("Iterative DP state transition.")
        else:
            category = "Arrays / Linear Scan"
            time_c = "O(n)"
            space_c = "O(n)" if uses_list_alloc else "O(1)"
            approach_parts.append("Single-pass linear scan.")
    else:
        category = "Math / Basics"
        time_c = "O(1)"
        space_c = "O(1)"
        approach_parts.append("Direct constant-time computation.")

    if func_names:
        fn = sorted(func_names)[0]
        approach_parts.append(f"(Entry function: `{fn}`).")

    return problem, category, time_c, space_c, " ".join(approach_parts)

def parse_header(source):
    lines = source.splitlines()
    meta = {}
    for line in lines[:8]:
        m = re.match(r"^#\s*(Problem|Category|Time Complexity|Approach)\s*:\s*(.+)$", line.strip())
        if m:
            meta[m.group(1)] = m.group(2).strip()
    if "Problem" in meta:
        tc_sc = meta.get("Time Complexity", "O(n) | Space Complexity: O(1)")
        tc_match = re.search(r"^(.*?)\s*\|\s*Space Complexity\s*:\s*(.*)$", tc_sc)
        if tc_match:
            tc = tc_match.group(1).strip()
            sc = tc_match.group(2).strip()
        else:
            tc, sc = tc_sc, "O(1)"
        return {
            "problem": meta["Problem"],
            "category": meta.get("Category", "Algorithms"),
            "time": tc,
            "space": sc,
            "approach": meta.get("Approach", ""),
        }
    return None

py_files = sorted(
    f for f in os.listdir(repo_root)
    if f.endswith(".py") and os.path.isfile(os.path.join(repo_root, f))
)

labeled_count = 0
file_meta = {}

for fname in py_files:
    fpath = os.path.join(repo_root, fname)
    with open(fpath, "r", encoding="utf-8") as f:
        content = f.read()

    meta = parse_header(content)
    if not meta:
        problem, category, time_c, space_c, approach = analyze_code(content, fname)
        header = (
            f"# Problem: {problem}\n"
            f"# Category: {category}\n"
            f"# Time Complexity: {time_c} | Space Complexity: {space_c}\n"
            f"# Approach: {approach}\n\n"
        )
        with open(fpath, "w", encoding="utf-8", newline="\n") as f:
            f.write(header + content.lstrip("\r\n"))
        print(f"Labeled: {fname} -> {problem} ({category}, {time_c}, {space_c})")
        labeled_count += 1
        meta = {
            "problem": problem,
            "category": category,
            "time": time_c,
            "space": space_c,
            "approach": approach,
        }
    file_meta[fname] = meta

if os.path.exists(readme_path):
    with open(readme_path, "r", encoding="utf-8") as f:
        readme = f.read()

    # Find current max index in table
    row_nums = [int(m.group(1)) for m in re.finditer(r"^\|\s*(\d+)\s*\|", readme, re.MULTILINE)]
    next_num = max(row_nums) + 1 if row_nums else 1

    new_rows = []
    new_summaries = []
    for fname in py_files:
        if f"({fname})" in readme or f"[`{fname}`]" in readme:
            continue
        m = file_meta[fname]
        new_rows.append(
            f"| {next_num} | **{m['problem']}** | [`{fname}`]({fname}) | {m['category']} | ${m['time']}$ | ${m['space']}$ | {m['approach']} |"
        )
        new_summaries.append(
            f"\n### {next_num}. {m['problem']}\n"
            f"- **File**: [`{fname}`]({fname})\n"
            f"- **Problem**: {m['problem']}\n"
            f"- **Approach**: {m['approach']}"
        )
        print(f"Added to README (#{next_num}): {fname}")
        next_num += 1

    if new_rows:
        # Insert new rows right after the last table row before '---'
        table_pattern = re.compile(r"(\|\s*\d+\s*\|[^\n]*\n)(\n---)", re.MULTILINE)
        if table_pattern.search(readme):
            readme = table_pattern.sub(r"\1" + "\n".join(new_rows) + r"\n\2", readme, count=1)

        # Insert new summaries right before '## ⚡ Automatic Syncing'
        summary_anchor = re.compile(r"(\n---\n\n## [⚡].*Automatic Syncing)", re.MULTILINE)
        if summary_anchor.search(readme):
            readme = summary_anchor.sub("\n" + "\n".join(new_summaries) + r"\n\1", readme, count=1)

        with open(readme_path, "w", encoding="utf-8", newline="\n") as f:
            f.write(readme)
'@

    $pyScript | & $pythonCmd - $repoRoot
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Auto-label/README script encountered an error." -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "Python not found in PATH; skipping auto-label and README update." -ForegroundColor Yellow
}

# Current branch
$branch = (git branch --show-current).Trim()
if (-not $branch) { $branch = "main" }

# Stage changes
git add -A

# Check for staged changes
git diff --cached --quiet
$hasChanges = ($LASTEXITCODE -ne 0)

if (-not $hasChanges) {
    Write-Host "No changes detected. Working tree clean!" -ForegroundColor Yellow
    exit 0
}

# Determine commit message
if ([string]::IsNullOrWhiteSpace($Message)) {
    $changedFiles = (git diff --cached --name-only) -join ", "
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $Message = "Auto-sync ($timestamp): $changedFiles"
}

Write-Host "Committing: $Message" -ForegroundColor Green
git commit -m "$Message"

Write-Host "Pushing to origin/$branch..." -ForegroundColor Cyan
git push origin $branch

if ($LASTEXITCODE -eq 0) {
    Write-Host "Synced successfully with GitHub repository!" -ForegroundColor Green
} else {
    Write-Host "Failed to push changes." -ForegroundColor Red
}
Write-Host "==============================================" -ForegroundColor DarkGray
Write-Host ""
