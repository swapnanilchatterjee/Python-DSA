# Problem: Climbing Stairs (LeetCode #70)
# Category: 1D Dynamic Programming
# Time Complexity: O(n) | Space Complexity: O(1)
# Approach: Space-optimized DP using two rolling variables (prev1, prev2).

def countWays(n):
    prev1=1
    prev2=1
    
    for i in range(2,n+1):
        curr=prev1+prev2
        prev2=prev1
        prev1=curr
        
        
    return prev1

n=4
print(countWays(n))