# Problem: Product of Array Except Self (LeetCode #238)
# Category: Arrays / Product Counting
# Time Complexity: O(n) | Space Complexity: O(1) aux
# Approach: Count zeros and compute total non-zero product to fill result array.

def productExceptSelf(arr):
    zeros=0
    idx=-1
    prod=1
    
    
    
    for i in range(len(arr)):
        if arr[i]==0:
            zeros+=1
            idx=i
        else:
            prod*=arr[i]
            
    res=[0]*len(arr)
    
    if zeros==0:
        for i in range(len(arr)):
            res[i]=prod//arr[i]
            
    elif zeros==1:
        res[idx]=prod
        
    return res

arr=[10,3,5,6,2]
res=productExceptSelf(arr)
print(" ".join(map(str,res)))