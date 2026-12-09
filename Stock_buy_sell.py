# Problem: Best Time to Buy and Sell Stock (LeetCode #121)
# Category: Arrays / Greedy
# Time Complexity: O(n) | Space Complexity: O(1)
# Approach: Single-pass scan tracking minimum price so far and maximum profit.

def maxProfit(prices):
    minSoFar=prices[0]
    res=0
    
    
    for i in range(1,len(prices)):
        minSoFar=min(minSoFar,prices[i])
        res=max(res,prices[i]-minSoFar)
        
    return res

prices=[7,10,1,3,6,9,2]
print(maxProfit(prices))