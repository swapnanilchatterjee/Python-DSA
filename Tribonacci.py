# Problem: Tribonacci Sequence
# Category: Sequence Generation / Dynamic Programming
# Time Complexity: O(n) | Space Complexity: O(1)
# Approach: Sliding window of three variables (first, second, third) for T_n.

def printTrib(n):
    if(n<1):
        return
    
    first = 0
    second = 0
    third = 1
    
    
    print(first," ",end="")
    if(n>1):
        print(second," ",end="")
    if(n>2):
        print(second," ",end="")
        
    for i in range(3,n):
        curr=first+second+third
        first=second
        second=third
        third=curr
        
        print(curr," ",end="")
        
n=10
printTrib(n)