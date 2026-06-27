//
//  LinkedListBuilder.swift
//  dsa
//
//  Created by Aman Verma on 12/04/26.
//


class LinkedListBuilder {

    // Build linked list from array
    static func build(_ arr: [Int]) -> ListNode? {
        guard !arr.isEmpty else { return nil }

        let head = ListNode(arr[0])
        var curr = head

        for i in 1..<arr.count {
            curr.next = ListNode(arr[i])
            curr = curr.next!
        }

        return head
    }

    // Convert linked list to array (VERY useful for tests)
    static func toArray(_ head: ListNode?) -> [Int] {
        var result: [Int] = []
        var curr = head

        while curr != nil {
            result.append(curr!.data)
            curr = curr?.next
        }

        return result
    }

    // Create cycle at given position (0-based index)
    static func createCycle(_ head: ListNode?, pos: Int) -> ListNode? {
        guard pos >= 0 else { return head }

        var curr = head
        var cycleNode: ListNode?
        var index = 0

        while curr?.next != nil {
            if index == pos {
                cycleNode = curr
            }
            curr = curr?.next
            index += 1
        }

        curr?.next = cycleNode
        return head
    }
}