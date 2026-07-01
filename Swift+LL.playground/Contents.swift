import UIKit

var greeting = "Hello, playground"

class LinkedList {
    var data: Int
    var next: LinkedList?
    
    init(data: Int) {
        self.data = data
    }

    func printLL(head: LinkedList?) {
        if head == nil {
            print("EOL ")
            return
        }
        print("\(head?.data ?? 0) ->", terminator: " ")
        printLL(head: head?.next)
    }

    func add1ToNumber(head: LinkedList?) -> (LinkedList?, Int) {
        if head == nil {
            return (head, 0)
        }
        let carry = add1ToNumber(head: head?.next)
        let current = (head?.data ?? 0) + (head?.next == nil ? 1 : carry.1)
        let rem = current / 10
        head?.data = current % 10
        return (head, rem)
    }

    func printLLInReverse(head: LinkedList?) {
        if head == nil {
            return
        }
        printLLInReverse(head: head?.next)
        print("\(head?.data ?? 0) ->", terminator: " ")
    }

    func getLength(head: LinkedList?) -> Int {
        if head == nil {
            return 0
        }
        if head?.next == nil {
            return 1
        }
        return getLength(head: head?.next) + 1
    }

    func insert(at index: Int, data: Int, head: LinkedList) -> LinkedList {
        let newNode = LinkedList(data: data)

        let length = getLength(head: head)

        if index == 0 {
            newNode.next = head
            return newNode
        } else if index < length {
            var localIndex = index - 1
            var tempNode: LinkedList? = head
            while localIndex != 0 {
                tempNode = tempNode?.next
                localIndex -= 1
            }
            let nextNode = tempNode?.next
            tempNode?.next = newNode
            newNode.next = nextNode
        } else {
            var tempNode: LinkedList? = head
            while tempNode?.next != nil {
                tempNode = tempNode?.next
            }
            tempNode?.next = newNode
        }

        return head
    }

    func delete(_ data: Int, head: LinkedList) -> LinkedList {
        let length = getLength(head: head)

        if head.data == data {
            if let newHead = head.next {
                return newHead
            }
        } else {
            var curr: LinkedList? = head
            while curr?.next != nil {
                if curr?.next?.data == data {
                    curr?.next = curr?.next?.next
                    break
                }
                curr = curr?.next
            }
        }

        return head
    }
}

func findCycle(head: LinkedList?) -> Bool {
    if head == nil && head?.getLength(head: head) ?? 0 <= 1 {
        return false
    }
    var slow: LinkedList? = head?.next
    var fast: LinkedList? = head?.next?.next
    if fast != nil {
        while slow !== fast {
            slow = slow?.next
            if slow != nil {
                fast = fast?.next?.next
                if fast == nil {
                    return false
                }
            } else {
                return false
            }
        }
        return true
    }
    return false
}

func findLengthOfCycle(head: LinkedList?) -> Int {
    if head == nil && head?.getLength(head: head) ?? 0 <= 1 {
        return 0
    }
    var slow: LinkedList? = head?.next
    var fast: LinkedList? = head?.next?.next
    if fast != nil {
        while slow !== fast {
            slow = slow?.next
            if slow != nil {
                fast = fast?.next?.next
                if fast == nil {
                    return 0
                }
            } else {
                return 0
            }
        }
        let tempSlow = slow
        var length = 0
        repeat {
            length += 1
            slow = slow?.next
        } while (tempSlow !== slow)
        return length
    }
    return 0
}

func findStartOfCycle(head: LinkedList?) -> Int {
    var length = findLengthOfCycle(head: head)
    if length > 1 {
        var fast: LinkedList? = head
        repeat {
            length -= 1
            fast = fast?.next
        } while (length != 0)
        
        var slow: LinkedList? = head
        repeat {
            slow = slow?.next
            fast = fast?.next
        } while (slow !== fast)
        return slow?.data ?? 999999
    }
    return 0
}

func reverseLinkedList(head: LinkedList?) -> LinkedList? {
    var current: LinkedList? = head
    var prev, next: LinkedList?

    while current != nil {
        next = current?.next
        current?.next = prev
        prev = current
        current = next
    }
    let newHead = prev
    return newHead
}

func removeDuplicates(head: LinkedList?) {
    if head == nil, head?.next == nil {
        return
    }
    if head?.data == head?.next?.data {
        head?.next = head?.next?.next
    }
    removeDuplicates(head: head?.next)
}

func mergeLinkedList(list1: LinkedList?, list2: LinkedList?) -> LinkedList? {
    var list1 = list1
    var list2 = list2
    var head: LinkedList?
    var current: LinkedList?
    while list1?.data != nil && list2?.data != nil {
        let ll1 = list1?.data ?? 0
        let ll2 = list2?.data ?? 0
        
        var tempNode: LinkedList = LinkedList(data: ll1 > ll2 ? ll2 : ll1)
        
        if current != nil {
            current?.next = tempNode
        } else {
            current = tempNode
            head = current
        }
        
        if ll1 > ll2 {
            list2 = list2?.next
        } else {
            list1 = list1?.next
        }
    }

    while list1?.data != nil {
        let ll1 = list1?.data ?? 0
        
        var tempNode: LinkedList?
        tempNode?.data = ll1
        
        if current != nil {
            current?.next = tempNode
        } else {
            current = tempNode
            head = current
        }
        
        list1 = list1?.next
    }

    while list2?.data != nil {
        let ll2 = list2?.data ?? 0
        
        var tempNode: LinkedList?
        tempNode?.data = ll2
        
        if current != nil {
            current?.next = tempNode
        } else {
            current = tempNode
            head = current
        }
        
        list2 = list2?.next
    }
    return head
}

func reverseLinkedListOnlyKNodes(head: LinkedList?, first: Int, last: Int) -> LinkedList? {
    var current: LinkedList? = head
    var prev, next: LinkedList?

    if current?.data == first {
        
    } else {
        while current?.next?.data ?? 0 != first {
            current = current?.next
        }
    }
    let startnode = current
    let endNode = current?.next
    current = endNode

    while current != nil {
        next = current?.next
        current?.next = prev
        prev = current
        current = next
        if prev?.data ?? 0 == last {
            break
        }
    }
    endNode?.next = current
    startnode?.next = prev
    return head
}

func checkPolindrome() {
    
}

var linkedList1 = LinkedList(data: 3)
linkedList1 = linkedList1.insert(at: 0, data: 1, head: linkedList1)
linkedList1 = linkedList1.insert(at: 1, data: 2, head: linkedList1)
linkedList1 = linkedList1.insert(at: 3, data: 4, head: linkedList1)
linkedList1 = linkedList1.insert(at: 4, data: 5, head: linkedList1)
linkedList1 = linkedList1.insert(at: 5, data: 6, head: linkedList1)
linkedList1 = linkedList1.insert(at: 6, data: 7, head: linkedList1)
linkedList1 = linkedList1.insert(at: 7, data: 8, head: linkedList1)

linkedList1.printLL(head: linkedList1)

let head = reverseLinkedListOnlyKNodes(head: linkedList1, first: 1, last: 3)
head?.printLL(head: head)

let _ = reverseLinkedListOnlyKNodes(head: linkedList1, first: 4, last: 6)
let _ = reverseLinkedListOnlyKNodes(head: linkedList1, first: 7, last: 9)

head?.printLL(head: head)

var linkedList2 = LinkedList(data: 3)
linkedList2 = linkedList2.insert(at: 0, data: 1, head: linkedList2)
linkedList2 = linkedList2.insert(at: 1, data: 2, head: linkedList2)
linkedList2 = linkedList2.insert(at: 3, data: 4, head: linkedList2)
linkedList2 = linkedList2.insert(at: 4, data: 5, head: linkedList2)
linkedList2 = linkedList2.insert(at: 5, data: 6, head: linkedList2)
linkedList2 = linkedList2.insert(at: 6, data: 7, head: linkedList2)
linkedList2 = linkedList2.insert(at: 7, data: 8, head: linkedList2)

print("DELETE")
linkedList2.printLL(head: linkedList2)
//Middle delete
linkedList2 = linkedList2.delete(3, head: linkedList2)
linkedList2.printLL(head: linkedList2)
//Head delete
linkedList2 = linkedList2.delete(1, head: linkedList2)
linkedList2.printLL(head: linkedList2)
//last delete
linkedList2 = linkedList2.delete(8, head: linkedList2)
linkedList2.printLL(head: linkedList2)

//linkedList1.printLLInReverse(head: linkedList1)
//print(linkedList1.getLength(head: linkedList1))

var head11 = LinkedList(data: 1)
var head21 = LinkedList(data: 2)
var head31 = LinkedList(data: 2)
var head41 = LinkedList(data: 4)
var head111 = LinkedList(data: 5)
var head112 = LinkedList(data: 5)
var head211 = LinkedList(data: 6)
var head311 = LinkedList(data: 8)
var head411 = LinkedList(data: 8)

head11.next = head21
head21.next = head31
head31.next = head41
head41.next = head111
head111.next = head112
head112.next = head211
head211.next = head311
head311.next = head411

head11.printLL(head: head11)

print(head11.getLength(head: head11))
head11.printLL(head: head11)
removeDuplicates(head: head11)
print(head11.getLength(head: head11))
head11.printLL(head: head11)

head411.next = head211

print(findCycle(head: head11))
print(findLengthOfCycle(head: head11))
print(findStartOfCycle(head: head11))

let headOfReverse = reverseLinkedList(head: linkedList1)
headOfReverse?.printLL(head: headOfReverse)
linkedList1.printLL(head: linkedList1)


let mergedHead = mergeLinkedList(list1: linkedList1, list2: head11)
mergedHead?.printLL(head: mergedHead)


func findIfNumberHappy(num: Int) -> Bool {
    if num <= 0 {
        return false
    }
    var slow: Int = num
    var fast: Int = num
    while true {
        slow = findSquareOfEachDigits(num: slow)
        if slow == 1 {
            return true
        }
        fast = findSquareOfEachDigits(num: findSquareOfEachDigits(num: fast))
        if fast == 1 {
            return true
        } else if slow == fast {
            return false
        }
    }
}

func findSquareOfEachDigits(num: Int) -> Int {
    var sum: Int = 0
    
    var remaining = num
    while remaining != 0 {
        let remainder = remaining % 10
        sum += remainder * remainder
        remaining = remaining / 10
    }
    return sum
}

findIfNumberHappy(num: 13)
findIfNumberHappy(num: 82)

//MARK: grp all even and odd

func oddEvenLinkedList(head: LinkedList?) -> LinkedList? {
    var cur = head
    var odd: LinkedList? = head
    var even: LinkedList? = head?.next
    var evenHead: LinkedList? = even
    
    while (even != nil) {
        odd?.next = even?.next
        if odd?.next != nil {
            odd = odd?.next
        }
        even?.next = odd?.next
        even = even?.next
    }
    odd?.next = evenHead 
    return head
}

var oddEvenLinkedList = LinkedList(data: 3)
oddEvenLinkedList = oddEvenLinkedList.insert(at: 0, data: 1, head: oddEvenLinkedList)
oddEvenLinkedList = oddEvenLinkedList.insert(at: 1, data: 2, head: oddEvenLinkedList)
oddEvenLinkedList = oddEvenLinkedList.insert(at: 3, data: 4, head: oddEvenLinkedList)
oddEvenLinkedList = oddEvenLinkedList.insert(at: 4, data: 5, head: oddEvenLinkedList)
oddEvenLinkedList = oddEvenLinkedList.insert(at: 5, data: 6, head: oddEvenLinkedList)
oddEvenLinkedList = oddEvenLinkedList.insert(at: 6, data: 7, head: oddEvenLinkedList)
oddEvenLinkedList = oddEvenLinkedList.insert(at: 7, data: 8, head: oddEvenLinkedList)

print("ODD EVEN")
print(oddEvenLinkedList.printLL(head: oddEvenLinkedList))
oddEvenLinkedList = oddEvenLinkedList(head: oddEvenLinkedList) ?? LinkedList(data: 3)
print(oddEvenLinkedList.printLL(head: oddEvenLinkedList))

print("Add 1 to number: ")

var addOneLinkedList = LinkedList(data: 9)
addOneLinkedList = addOneLinkedList.insert(at: 0, data: 9, head: addOneLinkedList)
addOneLinkedList = addOneLinkedList.insert(at: 1, data: 9, head: addOneLinkedList)
print(addOneLinkedList.printLL(head: addOneLinkedList))
let carryTuple = addOneLinkedList.add1ToNumber(head: addOneLinkedList)
if carryTuple.1 != 0 {
    addOneLinkedList = addOneLinkedList.insert(at: 0, data: carryTuple.1, head: addOneLinkedList)
}
print(addOneLinkedList.printLL(head: addOneLinkedList))

let carryTuple1 = addOneLinkedList.add1ToNumber(head: addOneLinkedList)
if carryTuple1.1 != 0 {
    addOneLinkedList = addOneLinkedList.insert(at: 0, data: carryTuple1.1, head: addOneLinkedList)
}
print(addOneLinkedList.printLL(head: addOneLinkedList))

print("DONE")
