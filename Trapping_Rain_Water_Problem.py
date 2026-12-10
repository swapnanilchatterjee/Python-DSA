# Problem: Trapping Rain Water (LeetCode #42)
# Category: Arrays / Two Pointers
# Time Complexity: O(n) | Space Complexity: O(1)
# Approach: Two-pointer inward scan tracking left max (lMax) and right max (rMax) to accumulate trapped water.

def maxWater(arr):
    if len(arr) < 3:
        return 0

    left=1
    right=len(arr)-2
    
    
    lMax=arr[left-1]
    rMax=arr[right+1]
    
    
    res=0
    
    while left<=right:
        if rMax<=lMax:
            res+=max(0,rMax-arr[right])
            
            rMax=max(rMax,arr[right])
            
            right-=1
            
        else:
            res+=max(0,lMax-arr[left])
            
            lMax=max(lMax,arr[left])
            
            left+=1
            
    return res 


arr=[3,0,1,0,4,0,2]
print(maxWater(arr))