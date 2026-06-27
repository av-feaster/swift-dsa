//
//  ReverseLinkList.swift
//  dsa
//
//  Created by Aman Verma on 13/04/26.
//


// Mental Model:
// Think of the linked list as a one-way chain.
// We walk through the list and reverse the direction of each arrow.
//
// At every step:
// 1. Save next node (so we don’t lose the remaining list)
// 2. Reverse current node’s pointer (point it backward)
// 3. Move prev forward (it becomes new head of reversed part)
// 4. Move current forward (continue traversal)
//
// Visual:
// prev <- current -> next
// becomes:
// prev <- current   next
//
// End result:
// prev will point to the new head of the reversed list

class ReverseLinkList {
    
    private(set) var head: ListNode?
    
    //ITERATIVE APPROACH
    func reverseLinkList(head: ListNode?) -> ListNode? {
        if let head = head {
            // we will reverse the link list if only head is available
            
            var current: ListNode? = head
            var prev: ListNode? = nil
            
            while let currentNode = current {
                    let nextNode = currentNode.next
                    currentNode.next = prev
                    prev = currentNode
                    current = nextNode
                }
            
            return prev
        } else {
            return nil
        }
    }
    
    
    // RECURSIVE APPROACH
    /*
      4 -> 3 -> 2 -> 1
      rev(4)  calls rev(3) calls rev(2) .....
     suppose
     (head - for which recursion is called)  rev(4) ->
         x <- 3(front) <-2 <- 1 (newHead)
     
     now adjust:
     head, front and newHead
     1.front points to null but should point to head
     2. 1 is the newHead that should be the newHead of Reversed LL
     3. head that is called for reversing should be pointed to null
     henceforth,
     front(3) -> head(4) :-> front.next = head
       head(4) -> x :-> head.next = nil
      return 1 : -> return newHead
       
     
     */
    func reverseLinkListRecursive(head: ListNode?) -> ListNode? {
        guard let head = head , let front = head.next else {
            return head
        }
        let newHead = reverseLinkListRecursive(head: front)
        front.next = head
        head.next = nil
        return newHead
    }
    
}


extension ReverseLinkList: LinkedListProblem {
    var name: String {
        "Reverse Linked List" 
    }
    
    func solve(_ head: ListNode?) -> ListNode? {
        return reverseLinkList(head: head)
        
        // or:
                // return reverseLinkListRecursive(head: head)
    }
    
    
}
