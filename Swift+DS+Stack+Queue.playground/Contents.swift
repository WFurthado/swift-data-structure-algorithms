import UIKit
import Foundation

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



//MARK: remove 4 numbers to get max sum

var maxSum = 0

func getMaxSum(arr1: [Int], arr2: [Int], count: Int, currentSum: Int) {
    if count == 0 {
        if currentSum > maxSum {
            maxSum = currentSum
        }
    }
    if arr1.count > 0 {
        let arrFirst = arr1.first!
        getMaxSum(arr1: Array(arr1.dropFirst()), arr2: arr2, count: count - 1, currentSum: currentSum + arrFirst)
    }
    if arr2.count > 0 {
        let arrFirst = arr2.first!
        getMaxSum(arr1: arr1, arr2: Array(arr2.dropFirst()), count: count - 1, currentSum: currentSum + arrFirst)
    }
}

let arr1 = [1, 2, 3, 4, 5]
let arr2 = [6, 1, 1, 1, 10]

getMaxSum(arr1: arr1, arr2: arr2, count: 4, currentSum: 0)

print(maxSum)


//MARK: remove max numbers so that the sum of all removed numbers doesn't cross a given sum

var maxRemovedNumber = 0

func getMaxRemovedNum(arr1: [Int], arr2: [Int], count: Int, currentReducedSum: Int) {
    if currentReducedSum >= 0 {
        if count > maxRemovedNumber {
            maxRemovedNumber = count
        }
    }
    if arr1.count > 0 {
        let arrFirst = arr1.first!
        if currentReducedSum - arrFirst >= 0 {
            getMaxRemovedNum(arr1: Array(arr1.dropFirst()), arr2: arr2, count: count + 1, currentReducedSum: currentReducedSum - arrFirst)
        }
    }
    if arr2.count > 0 {
        let arrFirst = arr2.first!
        if currentReducedSum - arrFirst >= 0 {
            getMaxRemovedNum(arr1: arr1, arr2: Array(arr2.dropFirst()), count: count + 1, currentReducedSum: currentReducedSum - arrFirst)
        }
    }
}

let arrReduced1 = [1, 2, 3, 4, 5]
let arrReduced2 = [6, 1, 1, 1, 10]

getMaxRemovedNum(arr1: arrReduced1, arr2: arrReduced2, count: 0, currentReducedSum: 12)

print(maxRemovedNumber)


//MARK: Rain Tapping

func getRainTappedUnit(arr: [Int]) -> Int {
    guard arr.count > 0 else { return 0 }
    
    var currentMax = arr.first!
    var resArr = arr.map { ele in
        if ele > currentMax {
            currentMax = ele
            return ele
        }
        return currentMax
    }
    
    resArr = resArr.reversed()

    var sum = 0
    
    var currentMax1 = arr.last!
    
    for (i, ele) in arr.reversed().enumerated() {
        if ele > currentMax1 {
            currentMax1 = ele
        }
        let resultant = min(currentMax1, resArr[i]) - ele
        sum += resultant > 0 ? resultant : 0
    }
    return sum
}

getRainTappedUnit(arr: [2, 3, 1, 4, 3, 0, 2])


//MARK: Skip char from a arr

func skipNUmber(num: Int, arr: [Int]) -> [Int] {
    if arr.count == 0 { return [] }
    
    let arrFirst = arr.first!
    var arrTemp = arr
    arrTemp.removeFirst()
    
    if num == arrFirst {
        return skipNUmber(num: num, arr: arrTemp)
    } else {
        var arrNew = [arrFirst]
        arrNew.append(contentsOf: skipNUmber(num: num, arr: arrTemp))
        return arrNew
    }
}

print(skipNUmber(num: 2, arr: [1, 2, 3, 4, 2, 7]))


//MARK: Largest Rectangle in Histogram

func largestRectangleInHistogram(arr: [Int]) -> Int {
    var intStack = Stack<Int>()
    intStack.push(ele: -1)
    
    let arrCount = arr.count
    var i = 0
    var ans = 0
    
    while i < arrCount {
        let peakedEle = intStack.peek() ?? -1
        if peakedEle == -1 {
            intStack.push(ele: i)
            i += 1
        } else if arr[i] >= arr[peakedEle] {
            intStack.push(ele: i)
            i += 1
        } else if let pop = intStack.pop() {
            let peakedElem = intStack.peek() ?? -1
            if peakedElem != -1 {
                let dummyAns = arr[pop] * (i - peakedElem - 1)
                if ans < dummyAns {
                    ans = dummyAns
                }
            }
        }
    }
    
    while intStack.count() != 1 {
        if let pop = intStack.pop() {
            let peakedElem = intStack.peek() ?? -1
            if peakedElem != -1 {
                let dummyAns = arr[pop] * (i - peakedElem - 1)
                if ans < dummyAns {
                    ans = dummyAns
                }
            } else {
                let dummyAns = arr[pop] * (i - peakedElem - 1)
                if ans < dummyAns {
                    ans = dummyAns
                }
            }
        }
    }
    
    return ans
}

largestRectangleInHistogram(arr: [3, 2, 20, 11, 5, 6, 3])


extension String {
    subscript(_ i: Int) -> String? {
        guard i < self.count else { return nil }
        return String(self[index(startIndex, offsetBy: i)])
    }
}


func decodeString(inputString: String) -> String {
    var ans = ""
    var stack = Stack<String>()
    
    var i = 0

    while i < inputString.count {
        let str = inputString[i] ?? ""
        if str == ")" {
            i += 2
            
            // frequency
            var freq = ""
            while inputString[i] != "}" {
                freq += inputString[i] ?? ""
                i += 1
            }
            
            let freqInt = Int(freq) ?? 0
            
            var repeatedStr = ""
            
            while stack.peek() != "(" {
                repeatedStr += stack.pop() ?? ""
            }
            
            var cureRepeatedStr = ""
            for _ in 0..<freqInt {
                cureRepeatedStr += repeatedStr
            }
            
            stack.pop()
            
            stack.push(ele: cureRepeatedStr)
            
        } else {
            stack.push(ele: str)
        }
        i += 1
    }
    
    while (stack.count() > 0) {
        ans += stack.pop() ?? ""
    }
    return String(ans.reversed())
}

print(decodeString(inputString: "a(bc(d){4}e){3}f"))
