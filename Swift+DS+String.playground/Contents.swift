import UIKit

struct Stack<T> {
    private var arr: [T] = []
    
    mutating func push(_ ele: T) {
        arr.append(ele)
    }
    
    mutating func pop() -> T? {
        guard arr.count > 0 else { return nil }
        return arr.removeLast()
    }

    func count() -> Int {
        arr.count
    }

    func peek() -> T? {
        arr.last
    }
}

extension String {
    subscript(_ ind: Int) -> String? {
        guard ind <= self.count else { return nil }
        return String(self[index(startIndex, offsetBy: ind)])
    }

    subscript(_ range: Range<Int>) -> String? {
        guard range.lowerBound >= 0, range.upperBound <= self.count else { return nil }
        
        let lowerBound = index(startIndex, offsetBy: range.lowerBound)
        let upperBound = index(startIndex, offsetBy: range.upperBound)
        
        return String(self[lowerBound..<upperBound])
    }
}


func mergeIntervals(arr: [(Int, Int)]) -> [(Int, Int)]  {
    if arr.count <= 1 { return arr }
    
    var ansArr = [(Int, Int)]()

    // start time sort
    var sortedArr = arr.sorted { $0.0 < $1.0 }
    
    var cur = sortedArr[0]

    sortedArr.dropFirst()

    for i in sortedArr {
        if cur.1 < i.0 {
            ansArr.append(cur)
            cur = i
        } else {
            cur.1 = i.1
        }
    }
    
    ansArr.append(cur)
    
    return ansArr
}

print(mergeIntervals(arr: [(1,3), (2,6), (8,10), (15,18)]))
print(mergeIntervals(arr: [(1,3), (2,6), (6,10), (8,18)]))


let firstStr1 = "anagram"
let secondStr2 = "nagaram"

print(firstStr1.sorted() == secondStr2.sorted())


//MARK: Remove K digits

let strr = "1432219"



func removeKElements(strr: String, k : Int) -> String {
    var stack = Stack<Int>()
    var k = k

    for i in strr {
        if k != 0, let lastEle = stack.peek(), lastEle >= (Int(String(i)) ?? 0) {
            _ = stack.pop()
            stack.push(Int(String(i)) ?? 0)
            k -= 1
        } else {
            stack.push(Int(String(i)) ?? 0)
        }
        print(stack.peek())
    }
    
    var ans: String = ""

    while stack.count() != 0 {
        if k == 0 {
            ans.append(String(stack.pop() ?? 0))
        } else {
            _ = stack.pop()
            k -= 1
        }
    }
    
    return String(ans.reversed())
}


removeKElements(strr: "1432219", k: 3)
removeKElements(strr: "54321", k: 3)
removeKElements(strr: "12345", k: 3)
removeKElements(strr: "12", k: 3)
removeKElements(strr: "12", k: 0)

func replacePlaceholders(_ givenString: String, _ givenDict: [String: String]) -> String {
    
    var resultString = ""
    var isPercentageFound = false
    var encodedStr = ""

    for str in givenString {
        let str = String(str)
        if isPercentageFound {
            if str == "%" {
                resultString += givenDict[encodedStr] ?? encodedStr
                isPercentageFound = false
                encodedStr = ""
            } else {
                encodedStr += str
                print(encodedStr)
            }
        } else if str == "%" {
            isPercentageFound = true
        } else {
            resultString += str
        }
    }

    return resultString
}


let givenDict = ["abc": "X", "def": "Y"]
let str = "one of the %abc% is very busy %z% most of the times %def% ok"

let output = replacePlaceholders(str, givenDict)
print(output)


func groupAnagram(_ givenStrings: [String]) -> [[String]] {
    var result = [[String]]()
    
    var dict = [String: [Int]]()
    
    for (ind, str) in givenStrings.enumerated() {
        let sortedStr = String(str.sorted())
        if let _ = dict[sortedStr] {
            dict[sortedStr]?.append(ind)
        } else {
            dict[sortedStr, default: []] = [ind]
        }
    }
    
    var ans = [[String]]()
    
    for val in dict.values {
        var intAns = [String]()
        for ind in val {
            intAns.append(givenStrings[ind])
        }
        ans.append(intAns)
    }

    return ans
}

print(groupAnagram(["abc","bca","cdab","xyz","zyx","yxz","foo"]))


// Weighted Interval scheduling
// (start, end, wt)

func weightedIntervalScheduling(_ intervals: [(Int, Int, Int)]) -> Int {
    
    let sortedInterval = intervals.sorted { $0.1 < $1.1 }
    
    func getNextNonOverlappingIndex(i: Int) -> Int? {
        if i == 0 { return nil }

        let cur = sortedInterval[i]
        
        print(i)
        for j in (0...(i-1)).reversed() {
            if cur.0 >= sortedInterval[j].1 {
                return j
            }
        }
        
        return nil
    }
    
    func getNextOverlappingIndexBS(i: Int) -> Int? {
        if i == 0 { return nil }
        
        let cur = sortedInterval[i]
        
        var middle: Int? = nil
        
        func intBinarySearch(low: Int, high: Int) {
            var low = low
            var high = high
            
            if low > high { return }
            
            let mid = low + ((high - low) / 2)
            
            if cur.0 >= sortedInterval[mid].1 {
                middle = mid
                intBinarySearch(low: mid, high: high)
            } else {
                intBinarySearch(low: low, high: mid)
            }
        }
        
        intBinarySearch(low: 0, high: i - 1)
    
        return middle
    }
    
    func maxProfit(i: Int) -> Int {
        if i < 0 { return 0 }
        
        var pick = 0
        
        if let j = getNextOverlappingIndexBS(i: i) {
            pick = sortedInterval[i].2 + maxProfit(i: j)
        } else {
            pick = sortedInterval[i].2
        }
        
        let non_pick = maxProfit(i: i - 1)
        return max(pick, non_pick)
    }
    
    
    func tabulationSolution() -> Int {
        var dp = Array(repeating: 0, count: sortedInterval.count)
        
        for i in 0 ..< sortedInterval.count {
            var pick = 0
            
            if let j = getNextNonOverlappingIndex(i: i) {
                pick = sortedInterval[i].2 + dp[j]
            } else {
                pick = sortedInterval[i].2
            }
            
            let non_pick = i == 0 ? 0 : dp[i - 1]
            dp[i] = max(pick, non_pick)
        }
        return dp[sortedInterval.count - 1]
    }
    return tabulationSolution()
    // return maxProfit(i: sortedInterval.count - 1) // recursion soln
}

print(weightedIntervalScheduling([(1, 3, 50), (3, 4, 20), (6, 19, 100), (2, 100, 20)]))



let compressedText = "a(bc(d){4}e){3}f"

func decompressText(_ compressedText: String) -> String {
    
    var stack = Stack<String>()
    var ind = 0
    var count = ""
    
    while ind < compressedText.count {
        let str = compressedText[ind] ?? ""
        
        if str == ")" {
            var poppedStr = stack.pop() ?? ""
            var concateString = ""
            
            while poppedStr != "(" {
                concateString = poppedStr + concateString
                poppedStr = stack.pop() ?? ""
            }
            stack.push(concateString)
        } else if str == "{" {
            ind += 1
            while compressedText[ind] != "}" {
                count += compressedText[ind] ?? ""
                ind += 1
            }
            
            let stackTop = stack.pop() ?? ""
            var intCount = Int(count) ?? 0
            var curAns = ""
            
            while intCount > 0 {
                curAns += stackTop
                intCount -= 1
            }
            
            stack.push(curAns)
            count = ""
        } else {
            stack.push(str)
        }
        ind += 1
    }
    
    var concateString = ""
    
    while stack.count() > 0 {
        var poppedStr = stack.pop() ?? ""
        concateString = poppedStr + concateString
    }

    return concateString
}
print(decompressText(compressedText))
print(decompressText("a{3}"))
print(decompressText("a(bc{3})d"))
print(decompressText("a(b(cd){2}e){2}f"))
print(decompressText(compressedText))
print(decompressText(compressedText))


func countOfAInString(i: Int, str: String) -> Int {
    if i == str.count {
        return 0
    }
    var count = 0
    for i in i..<str.count where str[i] == "a" {
        count += 1
    }
    return count
}

func minDeletionToMakeStringBalanced(i: Int, str: String) -> Int {
    if i == str.count {
        return 0
    }
    if str[i] == "a" {
        return minDeletionToMakeStringBalanced(i: i + 1, str: str)
    } else {
        let delete = 1 + minDeletionToMakeStringBalanced(i: i + 1, str: str)
        let keep = countOfAInString(i: i + 1, str: str)
        return min(delete, keep)
    }
}

minDeletionToMakeStringBalanced(i: 0, str: "aababbab")
minDeletionToMakeStringBalanced(i: 0, str: "aaaa")
minDeletionToMakeStringBalanced(i: 0, str: "bbbb")
minDeletionToMakeStringBalanced(i: 0, str: "")
minDeletionToMakeStringBalanced(i: 0, str: "abbbbbbb")
minDeletionToMakeStringBalanced(i: 0, str: "abbaabbabbbbb")


//func xyz() {
//    
//    var votes = [1, 5, 7, 13]
//    let sum = votes.reduce(0, +)
//    let votesToWIn = sum / 2 + 1
//    var ansArr: [[Int]] = [[Int]]()
//    
//    func numberOfWaysToWinElection(i: Int, curSum: Int, combination: [Int]) -> Int {
//        if i < 0 { return 0 }
//        print(i)
//        var pick = 0
//        
//        let sum = curSum + votes[i]
//        print(sum)
//        if sum >= votesToWIn {
//            var ansCombo = combination
//            ansCombo.append(votes[i])
//            ansArr.append(ansCombo)
//            print(ansCombo)
//            pick = 1 + numberOfWaysToWinElection(i: i - 1, curSum: sum, combination: ansCombo)
//        }
//        
//        let notPick = numberOfWaysToWinElection(i: i - 1, curSum: curSum, combination: combination)
//        
//        return pick + notPick
//    }
//    
//    let nn = numberOfWaysToWinElection(i: votes.count - 1, curSum: 0, combination: [])
//    print(nn)
//    print(ansArr)
//}
//
//xyz()

//Task {
//    numberOfWaysToWinElection(i: votes.count - 1, curSum: 0, combination: [])
//    
//    print(ansArr)
//}


func buySellStocks() {
    let arr = [7, 1, 5, 3, 6, 4]
    
    var prevBuy = 0
    var prevSell = 0
    var curBuy = 0
    var curSell = 0
    
    for i in (0 ..< arr.count).reversed() {
        curBuy = max(-arr[i] + prevSell, prevBuy)
        curSell = max(arr[i] + prevBuy, prevSell)
        prevBuy = curBuy
        prevSell = curSell
    }
    
    print(prevBuy)
}

buySellStocks()


// longest ploindromic prefix


let longestPolindromicPrefixIP = "racecarxyz"

func findLPS(str: String = "") -> String {
    
    var length = 0
    var i = 1
    let strCount = str.count
    
    var lpsArray = Array(repeating: 0, count: strCount)
    
    while i < strCount {
        if str[i] == str[length] {
            length = length + 1
            lpsArray[i] = length
            i += 1
        } else {
            if length != 0 {
                length = lpsArray[length - 1]
            } else {
                lpsArray[i] = 0
                i += 1
            }
        }
    }
    
    print(lpsArray)
    
    return str[0..<length] ?? ""
}

findLPS(str: longestPolindromicPrefixIP + "#" + String(longestPolindromicPrefixIP.reversed()))


func kadaneAlgo(nums: [Int]) -> (sum: Int, startIndex: Int, endIndex: Int) {
    var sum = Int.min
    var startIndex = 0
    var tempStart = 0
    var endIndex = 0
    var currentSum: Int = 0
    
    for (curIndex, num) in nums.enumerated() {
        currentSum += num
        
        if currentSum > sum {
            sum = currentSum
            startIndex = tempStart
            endIndex = curIndex
        }
        
        if currentSum < 0 {
            currentSum = 0
            tempStart = curIndex + 1
        }
    }
    return (sum: sum, startIndex: startIndex, endIndex: endIndex)
//    return (sum, startIndex, endIndex)
}

print(kadaneAlgo(nums: [-5, 5, -5, -9, 3, 4, 5]))

func circularKadaneAlgo(nums: [Int]) -> (sum: Int, startIndex: Int, endIndex: Int) {
    
    let maxKadane = kadaneAlgo(nums: nums)
    
    let invertedArr = nums.map { -$0 }
    
    let minKadane = kadaneAlgo(nums: invertedArr)
    
    // All are -ve
    if maxKadane.sum < 0 { return maxKadane }
    
    let minSum = -minKadane.sum
    
    let total = nums.reduce(0, +)
    
    let circularSum = total - minSum
    
    if circularSum <= maxKadane.sum {
        return maxKadane
    } else {
        
        
        
        return (circularSum, minKadane.startIndex, minKadane.endIndex)
    }
}

circularKadaneAlgo(nums: [5, -5, 5])
circularKadaneAlgo(nums: [-5, -3, 5])
circularKadaneAlgo(nums: [-5, -3, -5])


