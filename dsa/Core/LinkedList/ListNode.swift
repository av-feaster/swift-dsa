//
//  ListNode.swift
//  dsa
//
//  Created by Aman Verma on 12/04/26.
//

public class ListNode {
    var data: Int
    var next: ListNode?
    
    init(_ data: Int) {
        self.data = data
        self.next = nil
    }
    
    init(_ data: Int, _ next: ListNode?) {
        self.data = data
        self.next = next
    }
}
