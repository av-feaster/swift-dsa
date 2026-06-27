//
//  LinkedListPrinter.swift
//  dsa
//
//  Created by Aman Verma on 12/04/26.
//


class LinkedListPrinter {

    static func printList(_ head: ListNode?) {
        var curr = head
        var visited = Set<ObjectIdentifier>()

        while let node = curr {
            // Prevent infinite loop (cycle detection)
            let id = ObjectIdentifier(node)
            if visited.contains(id) {
                print("\(node.data) -> (cycle detected)")
                return
            }

            visited.insert(id)

            print(node.data, terminator: " -> ")
            curr = node.next
        }

        print("nil")
    }
}