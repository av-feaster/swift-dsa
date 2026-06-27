//
//  MiddleOfLinkedList.swift
//  dsa
//
//  Created by Aman Verma on 14/04/26.
//

class MiddleOfLinkedList {
    private (set) var head: ListNode?
    
    init(head: ListNode?) {
        self.head = head
    }
    
    func findMiddleNode(_ head: ListNode?) -> ListNode? {
//        return findMiddleNodeIterative(head)
        var node = findMiddleNodeIterative(head)
        if let node = node {
            print("Middle Node of LinkedList: \(node.data)\n")
        } else {
            print("Middle Node of LinkedList:\n nil")
        }
        return node
        
    }
    
    func countNodes(_ head: ListNode?) -> Int {
        var count = 0
        var current = head

        while current != nil {
            count += 1
            current = current?.next
        }

        return count
    }
    
    func findMiddleNodeIterative(_ head: ListNode?) -> ListNode? {
        guard var head = head else {
            return nil
        }
        var nodesCount = countNodes(head)
        let steps = nodesCount / 2
        var current: ListNode? = head
        for _ in 0..<steps {
            current = current?.next
        }
        
        return current
    }
    
    
    func findMiddleNodeOptimized(_ head: ListNode?) -> ListNode? {
        var slow = head
        var fast = head
        
        while fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
        }
        return slow
    }
    
    
    func midNode(head: ListNode?) -> ListNode? {
        var slow = head
        var fast = head
        
        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
            
        }
        
        return slow
    }
}


extension MiddleOfLinkedList: LinkedListProblem {
    var name: String {
        "MiddleOfLinkedList"
    }
    
    func solve(_ head: ListNode?) -> ListNode? {
        return findMiddleNode(head)
    }
    
    
}
