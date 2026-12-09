# Problem: Two Sum - Pair Check (LeetCode #1)
# Category: Arrays / Hashing
# Time Complexity: O(n) | Space Complexity: O(n)
# Approach: HashSet lookup for complement (target - num) in a single pass.

def twoSum(arr,target):
    s=set()
    
    for num in arr:
        complement=target-num
        
        if complement in s:
            return True
        
        s.add(num)
        
        
    return False


arr=[0,-1,2,-3,1]
target=-2
if twoSum(arr,target):
    print("true")
else:
    print("false")    