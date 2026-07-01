import UIKit

//MARK: Min distance between two numbers

let minDistArr = [1, 4, 4, 2, 0, 1]

let x = 1
let y = 2
var currentMinDist: Int?
var currentXY: Int?
var currentXYIndex: Int?

for (index, element) in minDistArr.enumerated() {
    if currentXY == element {
        currentXYIndex = index
    } else if element == x || element == y {
        if let locurrentMinDist = currentMinDist {
            let dist = index - (currentXYIndex ?? 0)
            if (locurrentMinDist > dist) {
                currentMinDist = dist
            }
        } else if let _ = currentXY {
            currentMinDist = index - (currentXYIndex ?? 0)
        }
        currentXY = element
        currentXYIndex = index
    }
}

currentMinDist ?? 0

//MARK: Stack

struct Stack<T> {
    private var arr: [T] = [T]()

    mutating func push(element: T) {
        arr.append(element)
    }

    mutating func pop() -> T? {
        guard let arrLast = arr.last else { return nil }
        arr.removeLast()
        return arrLast
    }

    func peek() -> T? {
        return arr.last
    }

    func count() -> Int {
        return arr.count
    }
}

extension String {
    subscript(i: Int) -> String {
        get {
            return String(self[self.index(self.startIndex, offsetBy: i)])
        }
    }
}

//MARK: Paranthesis checker

enum ParanthesisError: Error { // Error is important here, else can't use for throw
    case extraClosing
    case extraOpening
}

let arr = "[{(){}]([{}])"
let openingPars = "[({"
var openingParsStack: Stack<String> = Stack<String>()

func checkParanthesis() throws {
    let strCount = arr.count
    for i in 0..<strCount {
        let currentStr = arr[i]
        if openingPars.contains(currentStr) {
            openingParsStack.push(element: currentStr)
        } else {
            guard let lastOpenPars = openingParsStack.pop() else { throw ParanthesisError.extraClosing }
            if lastOpenPars == "[" && currentStr == "]" {
                continue
            } else if lastOpenPars == "(" && currentStr == ")" {
                continue
            } else if lastOpenPars == "{" && currentStr == "}" {
                continue
            } else {
                throw ParanthesisError.extraOpening
            }
        }
    }
    if openingParsStack.count() > 0 {
        throw ParanthesisError.extraOpening
    }
}

do {
    try checkParanthesis()
    print("Paranthesis in sync")
} catch ParanthesisError.extraClosing {
    print("Paranthesis NOT in sync xtra closing")
} catch ParanthesisError.extraOpening {
    print("Paranthesis NOT in sync xtra opening")
}


let s1 = "abdcfe"
let s2 = "poijjas"


func checkPrefix() -> String {
    func getCharIndex(str1: String, index: Int) -> String {
        let index1 = str1.index(str1.startIndex, offsetBy: index)
        return String(str1[index1])
    }
    let str1Count = s1.count
    var arrStr = [String]()
    for i in 0..<str1Count {
        arrStr.append(getCharIndex(str1: s1, index: i))
    }
    let str2Count = s2.count
    for j in 0..<str2Count {
        if arrStr.contains(getCharIndex(str1: s2, index: j)) {
            return "YES"
        }
    }
    return "NO"
}

checkPrefix()



//MARK: fibonnacci
var dict = [Int: Int]()

func findFibNumber(n: Int) -> Int {
    if n == 0 { return 0 }
    if n == 1 || n == 2 { return 1 }
    if dict[n] != nil {
        return dict[n] ?? 0
    } else {
        dict[n] = findFibNumber(n: n-1) + findFibNumber(n: n-2)
        return dict[n] ?? 0
    }
}

findFibNumber(n: 50)

//MARK: factorial

func findFactorial(n: Int) -> Int {
    if n <= 1 { return 1 }
    return n * findFactorial(n: n-1)
}

findFactorial(n: 5)

//MARK: sum of digits

func findSumOfDigits(n: Int) -> Int {
    let remainder = n % 10
    let div = n / 10
    if div == 0 {
        return remainder
    }
    return remainder + findSumOfDigits(n: div)
}

findSumOfDigits(n: 12345)

//MARK: product of digits

func findProductOfDigits(n: Int) -> Int {
    let remainder = n % 10
    if remainder == 0 { return 0 }
    let div = n / 10
    if div == 0 {
        return remainder
    }
    return remainder * findProductOfDigits(n: div)
}

findProductOfDigits(n: 12345)

//MARK: reverse of digits

func findReverseOfDigits(n: Int) -> Int {
    let remainder = n % 10
    let div = n / 10
    if div == 0 {
        return remainder
    }
    let ans = findReverseOfDigits(n: div)
    let count = String(ans ?? 0).count
    return (remainder * Int(pow(Double(10), Double(count)))) + ans
}

findReverseOfDigits(n: 12345)


//MARK: Count no of zeroes
func findNumberOfZeroesOfDigits(n: Int, numOfZeroes: Int = 0) -> Int {
    if n == 0 { return numOfZeroes }
    return findNumberOfZeroesOfDigits(n: n / 10, numOfZeroes: n % 10 == 0 ? numOfZeroes + 1 : numOfZeroes)
}

findNumberOfZeroesOfDigits(n: 1203405)

//MARK: Number of steps to reduce number to zero - u can divide by 2 if divisible by 2 otherwise subtract 1
func findNumberOfStepsOfDigits(n: Int, numOfSteps: Int = 0) -> Int {
    if n == 0 { return numOfSteps }
    return findNumberOfStepsOfDigits(n: n % 2 == 0 ? n / 2 : n - 1, numOfSteps: numOfSteps + 1)
}

findNumberOfStepsOfDigits(n: 12)


//MARK: find if array is sorted or not
func findSortedOrNot(arr: [Int], currentIndex: Int = 0) -> Bool {
    if currentIndex == arr.count - 1 {
        return true
    }
    if arr[currentIndex] < arr[currentIndex + 1] {
        return findSortedOrNot(arr: arr, currentIndex: currentIndex + 1)
    } else {
        return false
    }
}

findSortedOrNot(arr: [1, 2, 3, 6, 5])

//MARK: move zeros to end, normal sd be on same order
var moveZeroArr = [0, 1, 2, 0, 3, 0, 4, 0, 0, 5, 0, 0]
var i = 0, j = 0

let moveZeroArrCount = moveZeroArr.count
while j < moveZeroArrCount {
    if moveZeroArr[j] == 0 {
        j += 1
    } else {
        if i != j {
            let temp = moveZeroArr[i]
            moveZeroArr[i] = moveZeroArr[j]
            moveZeroArr[j] = temp
        }
        i += 1
        j += 1
    }
}

print(moveZeroArr)


//MARK: Max profit

func getMaxProfit(arr: [Int]) -> Int {
    let maxProfitArrCount = arr.count

    if maxProfitArrCount > 1 {
        var minTillNow = arr[0]
        var profit = 0

        if maxProfitArrCount > 2 {
            for i in 1..<maxProfitArrCount {
                let i = arr[i]
                if i < minTillNow {
                    minTillNow = i
                } else if profit < i - minTillNow {
                    profit = i - minTillNow
                }
            }
        }
        return profit
    }
    return 0
}

getMaxProfit(arr: [4, 3, 1, 5, 4, 7])

//MARK: get Max numbers that can removed from two stacks so that their sum doesn't cross sum

//var arrMax1 = [4, 2, 4, 6, 1]
//var arrMax2 = [2, 1, 8, 5]
//let sum = 10
//var min = 0
//
//func getMaxNumbersCount(isArr1: Bool? = nil, count: Int, remSum: Int) -> Int {
//    if isArr1 != nil {
//        if isArr1 ?? false, let arr1Ele = arrMax1.removeFirst() {
//
//        }
//    }
//}
//
//getMaxNumbersCount(count: 0, remSum: sum)

func towerOfHanoi(n: Int, Ainitial: String, Bsupport: String, Cfinal: String) {
    if n == 0 { return }
    towerOfHanoi(n: n - 1, Ainitial: Ainitial, Bsupport: Cfinal, Cfinal: Bsupport)
    print("Number \(n) : \(Ainitial) To \(Cfinal)")
    towerOfHanoi(n: n - 1, Ainitial: Bsupport, Bsupport: Ainitial, Cfinal: Cfinal)
}

towerOfHanoi(n: 4, Ainitial: "A", Bsupport: "B", Cfinal: "C")
