def countWays(n):
    if n == 0 or n == 1:
        return 1

    if n == 2:
        return 2

    prev3 = 1
    prev2 = 1
    prev1 = 2

    for i in range(3, n + 1):
        val = prev1 + prev2 + prev3

        prev3 = prev2
        prev2 = prev1
        prev1 = val

    return prev1


n = 4
print(countWays(n))
