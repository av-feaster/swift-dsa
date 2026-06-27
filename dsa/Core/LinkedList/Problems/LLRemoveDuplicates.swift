//
//  LLRemoveDuplicates.swift
//  dsa
//
//  Created by Aman Verma on 15/04/26.
//

class  LLRemoveDuplicates {
    private (set) var head: ListNode?
    
    init(head: ListNode?) {
        self.head = head
    }
    
    func removeDuplicates(_ head: ListNode?) -> ListNode? {
        return nil
    }
    
}


extension LLRemoveDuplicates: LinkedListProblem {
    var name: String {
        "LLRemoveDuplicates"
    }
    
    func solve(_ head: ListNode?) -> ListNode? {
        return removeDuplicates(head)
    }
    
    
}
