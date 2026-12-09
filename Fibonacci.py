# Problem: N-th Fibonacci Number
# Category: Space-Optimized Dynamic Programming
# Time Complexity: O(n) | Space Complexity: O(1)
# Approach: Iterative state transition with two rolling variables (prev1, prev2).

def nthFibonacci(n):
    if n <= 1:
        return n

    curr = 0
    prev1 = 1
    prev2 = 0

    for i in range(2, n + 1):
        curr = prev1 + prev2
        prev2 = prev1
        prev1 = curr

    return curr


n = int(input("Enter the value of n: "))
number = nthFibonacci(n)
print(f"The {n}th Fibonacci number is: {number}")
