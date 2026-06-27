//
//  KthNodeFromEnd.swift
//  dsa
//
//  Created by Aman Verma on 14/04/26.
//


class KthNodeFromEnd {
    
    func getNodesCount(_ head: ListNode?) -> Int {
        var currentCount = 0
        var curr = head
        while curr != nil {
            currentCount = currentCount + 1
            curr = curr?.next
            
        }
        return currentCount
    }
    
    func findKthNodeFromEndIterative(_ head: ListNode?, _ k: Int) -> ListNode? {
        guard let head = head else {
            return nil
        }
        
        let nodesCount = getNodesCount(head)
        // invalid case
        if k > nodesCount { return nil }
        var current: ListNode? =  head
        let stepsToTake = nodesCount - k
         print("steps \(stepsToTake)")
        
        for _ in 0..<stepsToTake {
            
            current = current?.next
            
        }
        return current
    }
    
    func findKthFromEndOptimized(_ head: ListNode?, _ k: Int) -> ListNode? {
        guard head != nil else {
            return nil
        }
        var slow = head
        var fast = head
        var steps = k;
        while(steps>0 && fast != nil) {
            steps = steps - 1
            fast = fast?.next ?? nil
        }
        
        while fast != nil {
            slow = slow?.next
            fast = fast?.next
        }
        
        return slow
        
        
    }
    
    func findKthFromEnd(_ head: ListNode?, int k: Int) -> ListNode? {
//        return findKthNodeFromEndIterative(head, k)
        return findKthFromEndOptimized(head, k)
    }
}


extension KthNodeFromEnd: LinkedListProblem {
    var name: String {
        "KthNodeFromEnd"
    }
    
    func solve(_ head: ListNode?) -> ListNode? {
        let k = Int(readLine() ?? "1") ?? 1
        return findKthFromEnd(head, int: k)
    }
    
    
}
