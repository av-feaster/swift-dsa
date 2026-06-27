//
//  SinglyLinkedList.swift
//  dsa
//
//  Created by Aman Verma on 12/04/26.
//


class SinglyLinkedList {
    private(set) var head: ListNode?
    
    init(head: ListNode? = nil) {
        self.head = head
    }
    
    
    func append(_ value: Int) {
        let newNode = ListNode(value)
        if head == nil {
            head = newNode
        } else {
            var current = head
            while current?.next != nil {
                current = current?.next
            }
            current?.next = newNode
        }
    }
    
    func getHead() -> ListNode? {
        return head
    }
    
    func getTail() -> ListNode? {
        var curr = head

        while let next = curr?.next {
            curr = next
        }

        return curr
    }
    
    func prepend(_ value: Int) {
        let newNode = ListNode(value)
        newNode.next = head
        head = newNode
    }
    
    func deleteAtHead() {
        head = head?.next
    }
    
    func deleteAtTail() {
        guard var current = head else { return }
        
        if current.next == nil {
            head = nil
            return
        }
        
        // Stop at second last node
         while current.next?.next != nil {
             current = current.next!
         }

         current.next = nil
    }
    
    
    func insertAtPosition(_ value: Int, _ position: Int) {
        guard position >= 0 else { return }
        
        let newNode = ListNode(value)
        
        if position == 0 {
            prepend(value)
            return
        }
        var currentIndex = 0
        var current = head
        
        while current != nil && currentIndex < position - 1 {
            current = current?.next
            currentIndex += 1
        }
        
        
        guard let prev = current else {
            print("Position out of bounds")
            return
        }
        
        newNode.next = prev.next
        prev.next = newNode
    }
    
    
    
}
