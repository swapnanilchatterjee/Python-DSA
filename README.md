# 🧠 Python Data Structures & Algorithms (Placement Prep)

[![Python](https://img.shields.io/badge/Python-3.x-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![DSA](https://img.shields.io/badge/DSA-Arrays%20%26%20DP-orange?style=for-the-badge)](https://github.com/swapnanilchatterjee/Python-DSA)
[![Status](https://img.shields.io/badge/Status-Active%20Prep-brightgreen?style=for-the-badge)](https://github.com/swapnanilchatterjee/Python-DSA)
[![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE)

A curated collection of Data Structures and Algorithms solutions implemented in **Python**, specifically tailored for campus placement coding rounds and technical interviews (FAANG, Tier-1 Product & Service companies).

Each solution focuses on:
- **Optimal Time Complexity**
- **$O(1)$ Space Optimization** (where applicable, rolling variables instead of full memoization tables)
- **Clean and readable code**

---

## 📑 Repository Index & Problem Breakdown

| # | Problem / Topic | File | Pattern / Category | Time Complexity | Space Complexity | Notes / References |
|---|-----------------|------|-------------------|-----------------|------------------|-------------------|
| 1 | **Climbing Stairs** | [`Climbing_stairs_to_reach_the_top.py`](Climbing_stairs_to_reach_the_top.py) | 1D Dynamic Programming | $O(n)$ | $O(1)$ | [LeetCode #70](https://leetcode.com/problems/climbing-stairs/) - Count ways taking 1 or 2 steps. |
| 2 | **Count Possible Decodings** | [`Count_Possible_Decoding.py`](Count_Possible_Decoding.py) | 1D Dynamic Programming | $O(n)$ | $O(1)$ | [LeetCode #91](https://leetcode.com/problems/decode-ways/) - Decode string mapping `'1'->'A'` ... `'26'->'Z'`. |
| 3 | **Stairs with 1, 2, or 3 Steps** | [`Count_ways_to_reach_the_nth_stair_using_step_1_2_or_3.py`](Count_ways_to_reach_the_nth_stair_using_step_1_2_or_3.py) | Tribonacci / 1D DP | $O(n)$ | $O(1)$ | Triple Step / Child hopping stairs with 3 choices. |
| 4 | **N-th Fibonacci Number** | [`Fibonacci.py`](Fibonacci.py) | Space-Optimized DP | $O(n)$ | $O(1)$ | Interactive prompt, rolling two-pointer state transition. |
| 5 | **Lucas Numbers** | [`Lucas_Number.py`](Lucas_Number.py) | Sequence DP | $O(n)$ | $O(1)$ | Lucas sequence with initial values $L_0 = 2, L_1 = 1$. |
| 6 | **Min Cost Climbing Stairs** | [`Minimum_cost_to_reach_the_top.py`](Minimum_cost_to_reach_the_top.py) | 1D Dynamic Programming | $O(n)$ | $O(1)$ | [LeetCode #746](https://leetcode.com/problems/min-cost-climbing-stairs/) - Pay cost to climb 1 or 2 steps. |
| 7 | **Minimum Cost Path in Grid** | [`min_cost_path.py`](min_cost_path.py) | 2D Grid DP | $O(m \times n)$ | $O(n)$ | Classical Grid DP moving Right, Down, and Diagonal; space-reduced to single row. |
| 8 | **Stickler Thief / House Robber** | [`Stickler_thief_max_sum_without_adjacent.py`](Stickler_thief_max_sum_without_adjacent.py) | 1D Dynamic Programming | $O(n)$ | $O(1)$ | [LeetCode #198](https://leetcode.com/problems/house-robber/) / GFG - Maximum loot without picking adjacent elements. |
| 9 | **Tribonacci Sequence** | [`Tribonacci.py`](Tribonacci.py) | Sequence Generation | $O(n)$ | $O(1)$ | Generation of $n$ Tribonacci terms where $T_n = T_{n-1} + T_{n-2} + T_{n-3}$. |
| 10 | **Product of Array Except Self** | [`Product_of_Array_Except_Self.py`](Product_of_Array_Except_Self.py) | Arrays / Product Counting | $O(n)$ | $O(1)$ aux | [LeetCode #238](https://leetcode.com/problems/product-of-array-except-self/) - Zero-count & total product approach. |
| 11 | **Best Time to Buy and Sell Stock** | [`Stock_buy_sell.py`](Stock_buy_sell.py) | Arrays / Greedy | $O(n)$ | $O(1)$ | [LeetCode #121](https://leetcode.com/problems/best-time-to-buy-and-sell-stock/) - Single-pass min-price tracking for max profit. |
| 12 | **Two Sum (Pair Check)** | [`Two_Sum.py`](Two_Sum.py) | Arrays / Hashing | $O(n)$ | $O(n)$ | [LeetCode #1](https://leetcode.com/problems/two-sum/) / GFG - HashSet complement lookup (`target - num`). |
| 13 | **Container With Most Water** | [`Container_with_most_water.py`](Container_with_most_water.py) | Arrays / Brute Force | $O(n^2)$ | $O(1)$ | [LeetCode #11](https://leetcode.com/problems/container-with-most-water/) - Pairwise max area `min(arr[i], arr[j]) * (j - i)`. |
| 14 | **Maximum Subarray Sum** | [`Kadane_Algo_MaxSum.py`](Kadane_Algo_MaxSum.py) | Arrays / Subarray Sum | $O(n^2)$ | $O(1)$ | [LeetCode #53](https://leetcode.com/problems/maximum-subarray/) - Evaluates all subarray sums to find the maximum. |
| 15 | **Trapping Rain Water** | [`Trapping_Rain_Water_Problem.py`](Trapping_Rain_Water_Problem.py) | Arrays / Two Pointers | $O(n)$ | $O(1)$ | [LeetCode #42](https://leetcode.com/problems/trapping-rain-water/) - Two-pointer scan tracking `lMax` and `rMax` boundaries. |

---

## 🔍 Detailed Problem Summaries

### 1. Climbing Stairs
- **File**: [`Climbing_stairs_to_reach_the_top.py`](Climbing_stairs_to_reach_the_top.py)
- **Problem**: You are climbing a staircase that takes $n$ steps to reach the top. Each time you can climb 1 or 2 steps. In how many distinct ways can you reach the top?
- **Approach**: The number of ways to reach step $i$ is the sum of ways to reach $i-1$ and $i-2$. Space is optimized to $O(1)$ by maintaining only `prev1` and `prev2`.

### 2. Count Possible Decodings
- **File**: [`Count_Possible_Decoding.py`](Count_Possible_Decoding.py)
- **Problem**: A message containing letters from A-Z is encoded to numbers using `'A' -> 1, 'B' -> 2, ..., 'Z' -> 26`. Given a string of digits, determine total number of ways to decode it.
- **Approach**: At index $i$, check if single digit `digits[i-1] != '0'` (contributes `prev1` ways) and if two digits form a number in range `[10, 26]` (contributes `prev2` ways). Space is compressed to $O(1)$.

### 3. Count Ways to Reach N-th Stair (Steps 1, 2, or 3)
- **File**: [`Count_ways_to_reach_the_nth_stair_using_step_1_2_or_3.py`](Count_ways_to_reach_the_nth_stair_using_step_1_2_or_3.py)
- **Problem**: A child can climb either 1, 2, or 3 steps at a time. Count how many possible ways the child can reach step $n$.
- **Approach**: Recurrence relation $T(n) = T(n-1) + T(n-2) + T(n-3)$ using 3 rolling variables.

### 4. N-th Fibonacci Number
- **File**: [`Fibonacci.py`](Fibonacci.py)
- **Problem**: Calculate the $n$-th number in the Fibonacci sequence.
- **Approach**: Space-optimized iterative solution avoiding $O(n)$ array allocation.

### 5. Lucas Numbers
- **File**: [`Lucas_Number.py`](Lucas_Number.py)
- **Problem**: Generate the $n$-th Lucas number where $L_0 = 2$, $L_1 = 1$, and $L_n = L_{n-1} + L_{n-2}$.
- **Approach**: Space-optimized iteration with custom seed values.

### 6. Min Cost Climbing Stairs
- **File**: [`Minimum_cost_to_reach_the_top.py`](Minimum_cost_to_reach_the_top.py)
- **Problem**: An integer array `cost` where `cost[i]` is cost of $i$-th step. Pay cost to climb 1 or 2 steps. Minimum cost to reach top of floor.
- **Approach**: State transition $dp[i] = cost[i] + \min(dp[i-1], dp[i-2])$ stored in two variables.

### 7. Minimum Cost Path
- **File**: [`min_cost_path.py`](min_cost_path.py)
- **Problem**: Given a 2D cost matrix, find minimum cost path from $(0, 0)$ to $(m-1, n-1)$ allowing moves Right, Down, and Diagonally Down-Right.
- **Approach**: Row-compressed 1D array DP buffer with rolling diagonal tracking variable $prev$, reducing space complexity from $O(m \times n)$ down to $O(n)$.

### 8. Stickler Thief (Maximum Sum Without Adjacent)
- **File**: [`Stickler_thief_max_sum_without_adjacent.py`](Stickler_thief_max_sum_without_adjacent.py)
- **Problem**: Maximize stolen loot from houses in a line such that no two adjacent houses are robbed.
- **Approach**: $dp[i] = \max(arr[i] + dp[i-2], dp[i-1])$, space-optimized to two variables (`secondLast` and `last`).

### 9. Tribonacci Series
- **File**: [`Tribonacci.py`](Tribonacci.py)
- **Problem**: Generate the first $n$ terms of Tribonacci sequence ($T_0=0, T_1=0, T_2=1$).
- **Approach**: Constant extra space sliding window of 3 variables.

### 10. Product of Array Except Self
- **File**: [`Product_of_Array_Except_Self.py`](Product_of_Array_Except_Self.py)
- **Problem**: Given an integer array `arr`, return an array `res` such that `res[i]` equals the product of all elements of `arr` except `arr[i]`.
- **Approach**: Counts the number of zeros (`zeros`) and computes the product of all non-zero elements (`prod`). If `zeros == 0`, sets `res[i] = prod // arr[i]`; if `zeros == 1`, only `res[idx] = prod`; if `zeros > 1`, all elements remain `0`.

### 11. Best Time to Buy and Sell Stock
- **File**: [`Stock_buy_sell.py`](Stock_buy_sell.py)
- **Problem**: Given an array `prices` where `prices[i]` is the stock price on day $i$, find the maximum profit achievable from a single buy and sell transaction.
- **Approach**: Single-pass greedy scan tracking the lowest price seen so far (`minSoFar`) and updating `res = max(res, prices[i] - minSoFar)`.

### 12. Two Sum (Pair Check)
- **File**: [`Two_Sum.py`](Two_Sum.py)
- **Problem**: Given an integer array `arr` and a `target`, determine whether any two distinct elements in `arr` sum up to `target`.
- **Approach**: Iterates through `arr` using a `set` (`s`) to store seen elements, checking whether `target - num` already exists in `s` in $O(1)$ average lookup time.

### 13. Container With Most Water
- **File**: [`Container_with_most_water.py`](Container_with_most_water.py)
- **Problem**: Given an integer array `arr` where each element represents the height of a vertical line, find two lines that together with the x-axis form a container holding the most water.
- **Approach**: Checks all pairs `(i, j)` with `j > i`, computes `min(arr[i], arr[j]) * (j - i)`, and tracks the maximum area in `res`.

### 14. Maximum Subarray Sum
- **File**: [`Kadane_Algo_MaxSum.py`](Kadane_Algo_MaxSum.py)
- **Problem**: Given an integer array `arr`, find the contiguous subarray with the largest sum and return its sum.
- **Approach**: Iterates over all starting indices `i` and ending indices `j`, accumulating `currSum` and updating `res = max(res, currSum)`.

### 15. Trapping Rain Water
- **File**: [`Trapping_Rain_Water_Problem.py`](Trapping_Rain_Water_Problem.py)
- **Problem**: Given an array `arr` of non-negative integers representing elevation bars of width 1, compute how much water can be trapped after raining.
- **Approach**: Uses two inward-moving pointers (`left` and `right`) while maintaining `lMax` and `rMax`, adding `max(0, bound - arr[idx])` at each step in $O(n)$ time and $O(1)$ space.

---

## ⚡ Automatic Syncing (One-Click & Real-Time)

To make it seamless to push whenever you add or modify a solution file, two sync options are provided:

### Option 1: Live Real-Time Auto-Watcher (Recommended)
Automatically detects any new files or edits you save and pushes them to GitHub after a 5-second debounce.

Run in PowerShell:
```powershell
.\watch-and-sync.ps1
```
*Keep this terminal open in the background while you code — whenever you save a new `.py` file, it will automatically stage, commit, and push to GitHub!*

---

### Option 2: Quick Sync Script (One-Click)
Run either script whenever you want to manually sync all changes at once:

- **Windows Batch (Double-clickable in File Explorer)**:
  ```cmd
  sync.bat
  ```
  Or pass a custom commit message:
  ```cmd
  sync.bat "Added binary search solutions"
  ```

- **PowerShell**:
  ```powershell
  .\sync.ps1 -Message "Solved LeetCode 198"
  ```

---

## 🚀 How to Run Any Solution

Ensure Python 3 is installed, then execute:

```bash
# Example 1: Run Climbing Stairs
python Climbing_stairs_to_reach_the_top.py

# Example 2: Run Decode Ways
python Count_Possible_Decoding.py

# Example 3: Run Fibonacci
python Fibonacci.py
```

---

## 👤 Author

- **Swapnanil Chatterjee** - [@swapnanilchatterjee](https://github.com/swapnanilchatterjee)
- Goal: Placement & Technical Interview Mastery
