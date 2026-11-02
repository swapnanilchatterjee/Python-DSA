def lucasnum(n):
    if n < 1:
        return n

    curr = 0
    prev1 = 1
    prev2 = 2

    for i in range(2, n + 1):
        curr = prev1 + prev2
        prev2 = prev1
        prev1 = curr

    return curr


n = 7
print(lucasnum(n))
