# Problem: Count Possible Decodings / Decode Ways (LeetCode #91)
# Category: 1D Dynamic Programming
# Time Complexity: O(n) | Space Complexity: O(1)
# Approach: Space-optimized DP checking valid 1-digit and 2-digit decodings.

def countWays(digits):
    n=len(digits)
    
    if n==0 or digits[0]=='0':
        return 0
    
    prev1,prev2=1,0
    
    for i in range(1,n+1):
        current=0
        if digits[i-1]!='0':
            current+=prev1
            
        if i>1:
            two_digit=(int(digits[i-2])*10+int(digits[i-1]))
            if 10<=two_digit<=26:
                current+=prev2
        prev2=prev1
        prev1=current
        
    return prev1

digits='121'
print(countWays(digits))