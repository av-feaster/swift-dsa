//
//  LinkedListRunnerHelper.swift
//  dsa
//
//  Created by Aman Verma on 14/04/26.
//


final class LinkedListRunnerHelper {
    
    // MARK: - Build Linked List from Array
    static func buildList(_ values: [Int]) -> ListNode? {
        guard !values.isEmpty else { return nil }
        
        let head = ListNode(values[0])
        var current = head
        
        for value in values.dropFirst() {
            let node = ListNode(value)
            current.next = node
            current = node
        }
        
        return head
    }
    
    // MARK: - Convert Linked List to Array
    static func toArray(_ head: ListNode?) -> [Int] {
        var result: [Int] = []
        var current = head
        
        while let node = current {
            result.append(node.data)
            current = node.next
        }
        
        return result
    }
    
    // MARK: - Print Linked List
    static func printList(_ head: ListNode?) {
        var current = head
        
        while let node = current {
            print(node.data, terminator: " -> ")
            current = node.next
        }
        
        print("nil")
    }
}