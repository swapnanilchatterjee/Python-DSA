# Problem: Min Cost Climbing Stairs (LeetCode #746)
# Category: 1D Dynamic Programming
# Time Complexity: O(n) | Space Complexity: O(1)
# Approach: Space-optimized DP tracking minimum cost using prev1 and prev2.

def minCostClimbingStairs(cost):
    n = len(cost)

    if n == 1:
        return cost[0]

    prev2 = cost[0]
    prev1 = cost[1]

    for i in range(2, n):
        curr = cost[i] + min(prev1, prev2)
        prev2 = prev1
        prev1 = curr

    return min(prev1, prev2)


cost = [16, 19, 10, 12, 18]
print(minCostClimbingStairs(cost))
