# Problem: Maximum Subarray Sum (LeetCode #53)
# Category: Arrays / Subarray Sum (Brute Force)
# Time Complexity: O(n^2) | Space Complexity: O(1)
# Approach: Nested loops to evaluate every subarray sum and track the maximum.

def maxSubarraySum(arr):
    res = arr[0]
  
    # Outer loop for starting point of subarray
    for i in range(len(arr)):
        currSum = 0
      
        # Inner loop for ending point of subarray
        for j in range(i, len(arr)):
            currSum = currSum + arr[j]
          
            # Update res if currSum is greater than res
            res = max(res, currSum)
          
    return res


arr = [2, 3, -8, 7, -1, 2, 3]
print(maxSubarraySum(arr))