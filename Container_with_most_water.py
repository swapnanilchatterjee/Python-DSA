# Problem: Container With Most Water (LeetCode #11)
# Category: Arrays / Brute Force
# Time Complexity: O(n^2) | Space Complexity: O(1)
# Approach: Check all pairs (i, j) and compute min(arr[i], arr[j]) * (j - i).

def maxWater(arr):
    n=len(arr)
    res=0
    for i in range(n):
        for j in range(i+1,n):
            
            amount=min(arr[i],arr[j])*(j-i)
            res=max(amount,res)
    return res

arr=[2,1,8,6,4,6,5,5]
print(maxWater(arr))