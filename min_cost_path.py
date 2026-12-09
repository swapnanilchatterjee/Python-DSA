# Problem: Minimum Cost Path in a Grid
# Category: 2D Grid Dynamic Programming
# Time Complexity: O(m * n) | Space Complexity: O(n)
# Approach: Row-compressed 1D DP array with a rolling diagonal variable (prev).

def minCost(cost):
    m = len(cost)
    n = len(cost[0])
    dp = [0] * n

    dp[0] = cost[0][0]

    for j in range(1, n):
        dp[j] = dp[j - 1] + cost[0][j]

    for i in range(1, m):
        prev = dp[0]
        dp[0] = dp[0] + cost[i][0]

        for j in range(1, n):
            temp = dp[j]

            dp[j] = cost[i][j] + min(dp[j], dp[j - 1], prev)
            prev = temp

    return dp[n - 1]


cost = [[1, 2, 3], [4, 8, 2], [1, 5, 3]]
print(minCost(cost))
