//
//  LinkedListProblemRunner.swift
//  dsa
//
//  Created by Aman Verma on 14/04/26.
//


final class LinkedListProblemRunner {
    
    static func run(
        _ problem: LinkedListProblem,
        input: [Int],
    ) {
        print("\n==============================")
        print("🚀 \(problem.name)")
        print("==============================\n")
        
        // Build input list
        let head = LinkedListRunnerHelper.buildList(input)
        
        print("Input:")
        LinkedListRunnerHelper.printList(head)
        
        // Solve
        let result = problem.solve(head)
        
        print("\nOutput:")
        LinkedListRunnerHelper.printList(result)
        
        // Debug-friendly array view
        let outputArray = LinkedListRunnerHelper.toArray(result)
        print("\nArray:", outputArray)
        
        print("\n==============================\n")
    }
}
