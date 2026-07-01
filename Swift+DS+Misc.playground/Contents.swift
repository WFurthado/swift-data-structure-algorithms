import UIKit
import Foundation


struct Point: Hashable {
    let x: Int
    let y: Int
}

let pointSet: Set<Point> = [Point(x: 1, y: 2), Point(x: 3, y: 4)]


final class PointClass: Hashable {
    let x: Int
    let y: Int
    
    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(x)
        hasher.combine(y)
    }
    
    static func ==(lhs: PointClass, rhs: PointClass) -> Bool {
        lhs.x == rhs.x && lhs.y == rhs.y
    }
}


let pointClassSet: Set<PointClass> = [PointClass(x: 1, y: 2), PointClass(x: 2, y: 2)]

let p1 = PointClass(x: 1, y: 2)
let p2 = PointClass(x: 1, y: 2)
let p3 = PointClass(x: 3, y: 4)

var setClass: Set<PointClass> = [p1, p3, p2]
setClass.count
print(setClass.contains(p2)) // true ✅ because == and hash are correct

       
// Type '(Int, Int)' does not conform to protocol 'Hashable'
// var setTuple: Set<(Int, Int)> = [ (1, 2), (2, 3) ]
// setTuple.count


var setArrInt: Set<[Int]> = Set<[Int]>()

setArrInt.insert(Array(1...3))
setArrInt.insert(Array(1...4))
setArrInt.insert(Array(1...3))

setArrInt.count
print(setArrInt)


func quickSort<T: Comparable>(arr: [T]) -> [T] {
    if arr.count <= 1 {
        return arr
    }
    let pivot = arr[arr.count / 2]
    let lesser = arr.filter { $0 < pivot }
    let equal = arr.filter { $0 == pivot }
    let greater = arr.filter { $0 > pivot }
    
    return quickSort(arr: lesser) + equal + quickSort(arr: greater)
}

let arr1 = [8,93,2]
print(quickSort(arr: arr1))

extension String {
    subscript(idx: Int) -> String {
        String(self[index(startIndex, offsetBy: idx)])
    }
}

var string = "Hello, world!"

var firstChar = string[5] // No error, returns "H" as a String
firstChar


//MARK: STACK
struct Stack<T> {
    private var arr = [T]()
    
    mutating func push(ele: T) {
        arr.append(ele)
    }

    mutating func pop() -> T? {
        if arr.count == 0 { return nil }
        return arr.removeLast()
    }

    mutating func peek() -> T? {
        return arr.last
    }

    func count() -> Int {
        return arr.count
    }
}

//MARK: QUEUE
struct Queue<T> {
    private var arr = [T]()
    
    mutating func push(ele: T) {
        arr.append(ele)
    }

    mutating func pop() -> T? {
        if arr.count == 0 { return nil }
        return arr.removeFirst()
    }

    mutating func peek() -> T? {
        return arr.first
    }

    func count() -> Int {
        return arr.count
    }
}

//MARK: Queue using Stack

struct QueueUsingStack<T> {
    private var stack1 = Stack<T>()
    private var stack2 = Stack<T>()

    mutating func push(ele: T) {
        if stack2.count() == 0 {
            stack2.push(ele: ele)
        } else {
            stack1.push(ele: ele)
        }
    }

    mutating func pop() -> T? {
        if stack2.count() == 0 {
            while stack1.count() > 1 {
                stack2.push(ele: stack1.pop()!)
            }
            return stack1.pop()
        }
        return stack2.pop()
    }

    func count() -> Int {
        return self.stack1.count() + self.stack2.count()
    }
}

//MARK: largest subarray with sum ZERO(0)

let arr = [3, -1, 2, -2, 1, 7, 7]
var dict = [Int: Int]()
var sum = 0
var maxLengthTillNow = 0

for (index, value) in arr.enumerated() {
    sum += value
    if let lastSumIndex = dict[sum] {
        let subArrayLength = index - lastSumIndex
        if maxLengthTillNow < subArrayLength {
            maxLengthTillNow = subArrayLength
        }
    } else {
        dict[sum] = index
    }
}

print(maxLengthTillNow)


//MARK: Longest increasing subsequence

let lcsString1 = ["l", "o", "n", "g", "e", "s", "t"]
let lcsString2 = ["s", "t", "o", "n", "e"]

var lcsArray = Array(repeating: Array(repeating: 0, count: lcsString1.count), count: lcsString2.count)

for (index2, string2) in lcsString2.enumerated() {
    for (index1, string1) in lcsString1.enumerated() {
        if string1 == string2 {
            if index2 == 0 || index1 == 0 {
                lcsArray[index2][index1] = 1
            } else {
                lcsArray[index2][index1] = lcsArray[index2 - 1][index1 - 1] + 1
            }
        } else {
            if index2 == 0 && index1 == 0 {
                lcsArray[index2][index1] = 0
            } else if index2 == 0 {
                lcsArray[index2][index1] = lcsArray[index2][index1 - 1]
            } else if index1 == 0 {
                lcsArray[index2][index1] = lcsArray[index2 - 1][index1]
            } else {
                lcsArray[index2][index1] = max(lcsArray[index2 - 1][index1], lcsArray[index2][index1 - 1])
            }
        }
    }
}

print(lcsArray)


//MARK: Tower Hanoi Problem

var sourceStack: Stack<Int> = Stack<Int>()

sourceStack.push(ele: 6)
sourceStack.push(ele: 5)
sourceStack.push(ele: 4)
sourceStack.push(ele: 3)
sourceStack.push(ele: 2)
sourceStack.push(ele: 1)

var helperStack: Stack<Int> = Stack<Int>()
var destinationStack: Stack<Int> = Stack<Int>()

func towerOfHanoi(numberOfDisc: Int, sourceStack: inout Stack<Int>, helperStack: inout Stack<Int>, destinationStack: inout Stack<Int>) {
    if numberOfDisc == 1 {
        let discSS1 = sourceStack.pop() ?? 0
        destinationStack.push(ele: discSS1)
        return
    }
    
    towerOfHanoi(numberOfDisc: numberOfDisc - 1, sourceStack: &sourceStack, helperStack: &destinationStack, destinationStack: &helperStack)
    
    let discS1 = sourceStack.pop() ?? 0
    destinationStack.push(ele: discS1)
    
    towerOfHanoi(numberOfDisc: numberOfDisc - 1, sourceStack: &helperStack, helperStack: &sourceStack, destinationStack: &destinationStack)
}

towerOfHanoi(numberOfDisc: sourceStack.count(), sourceStack: &sourceStack, helperStack: &helperStack, destinationStack: &destinationStack)

print(sourceStack)
print(helperStack)
print(destinationStack)


//MARK: Print all subsets of n natural numbers

print("")

func printAllSubsets(answer: [Int], current: Int) {
    if current == 0 {
        print("\(answer) ->", terminator: "")
        return
    }
    
    
    var ans = answer
    ans.append(current)

    printAllSubsets(answer: ans, current: current - 1)
    printAllSubsets(answer: answer, current: current - 1)
}

printAllSubsets(answer: [], current: 3)


//MARK: Place tiles of size 1*m in a floor of size n*m

func placeTiles(n: Int, m: Int) -> Int {
    if n == 0 {
        return 1
    }
    
    var verticalTile = 0
    if n >= m {
        verticalTile = placeTiles(n: n - m, m: m)
    }
    let horizontalTile = placeTiles(n: n - 1, m: m)

    return verticalTile + horizontalTile
}

print("")
print(placeTiles(n: 3, m: 3))


//MARK: number of ways you can invite n people either one or pair

func numberOfGuests(numberOfPeople: Int) -> Int {
    
    if numberOfPeople <= 0 { return 0 }
    
    if numberOfPeople == 1 { return 1 }
    
    if numberOfPeople == 2 { return 2 }

    return numberOfGuests(numberOfPeople: numberOfPeople - 1) + (numberOfPeople - 1) * numberOfGuests(numberOfPeople: numberOfPeople - 2)
}

print("")
print(numberOfGuests(numberOfPeople: 4))


//MARK: Add two string

func addStrings(_ num1: String, _ num2: String) -> String {
    var num1Count = num1.count
    var num2Count = num2.count

    var i = 0
    var j = 0
    
    var stack1 = Stack<String>()
    var stack2 = Stack<String>()

    while i < num1Count && num1[i] != "." {
        stack1.push(ele: num1[i])
        i += 1
    }
    
    while j < num2Count && num2[j] != "." {
        stack2.push(ele: num2[j])
        j += 1
    }
    
    while i < num1Count || j < num2Count {
        stack1.push(ele: (i < num1Count) ? String(num1[i]) : "0")
        stack2.push(ele: (j < num2Count) ? String(num2[j]) : "0")
        i += 1
        j += 1
    }
    
    print(stack1)
    print(stack2)
    
    var carry = 0
    var ansString: String = ""

    while stack1.count() > 0 || stack2.count() > 0 {
        let first = stack1.pop() ?? "0"
        let second = stack2.pop() ?? "0"
        
        if first != "." || second != "." {
            let ans = (Int(first) ?? 0) + (Int(second) ?? 0) + carry
            
            carry = ans / 10
            
            ansString += "\(ans % 10)"
        } else {
            ansString += "."
        }
    }
    
    if carry > 0 {
        ansString += "\(carry)"
    }
    return String(ansString.reversed())
}

print(addStrings("189.8691", "123.18"))
print(addStrings("189.8691", "23"))
print(addStrings("99999.8691", "123.18"))
print(addStrings("0.8691", "123"))
print(addStrings("129", "123"))
print(addStrings("123.8", "81.7691"))





var arr11 = [(1, 2), (2, 4), (2, 3), (5, 5), (3, 3), (4, 7)]

print(arr11)

arr11.sort { $0.0 < $1.0 }

print(arr11)

var arr1111 = [4, 5, 2, 1, 3]

print(arr1111.sorted(by: <))

var arr11111 = [4, 5, 2, 1, 3]

print(arr11111.sorted())

var arr111111 = [4, 5, 2, 1, 3]

print(arr111111.sorted(by: >))


