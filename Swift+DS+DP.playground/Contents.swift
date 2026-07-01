import UIKit

var greeting = "Hello, playground"

//MARK: fibonacci
//MARK: Straircase problem - similar

func getFibonacci(n: Int) -> Int {
    if n == 0 { return 0 }
    if n <= 2 { return 1 }
    func interanalFibonacci(num1: Int, num2: Int, n: Int) -> Int {
        if n == 2 { return num1 + num2 }
        return interanalFibonacci(num1: num2, num2: num1 + num2, n: n - 1)
    }
    return interanalFibonacci(num1: 1, num2: 1, n: n - 1)
}

getFibonacci(n: 8)

//MARK: Frog jump
// Normal recursion
func frogJump(arr: [Int]) -> Int {
    var minSum = INT_MAX
    let arrCount = arr.count - 1
    
    func intFrogJump(index: Int, currentSum: Int) {
        if index == arrCount, minSum > currentSum {
            minSum = Int32(currentSum)
        } else {
            if index < arrCount {
                let diff = abs(arr[index] - arr[index + 1])
                intFrogJump(index: index + 1, currentSum: currentSum + diff)
            }
            if index < arrCount - 1 {
                let diff = abs(arr[index] - arr[index + 2])
                intFrogJump(index: index + 2, currentSum: currentSum + diff)
            }
        }
    }
    intFrogJump(index: 0, currentSum: 0)
    return Int(minSum)
}

print(frogJump(arr: [10, 20, 30, 10]))


//Space optimization

func frogJumpKSteps(arr: [Int], k: Int) -> Int {
    let arrCount = arr.count
    
    if arrCount <= 1 { return arr.first ?? 0 }
    
    var prevArray = Array(repeating: 0, count: k)
    
    for (index, ele) in arr.enumerated() {
        if index > 0 {
            var min1 = INT_MAX
            for i in 0 ... (index - 1) {
                min1 = min(min1, Int32(prevArray[i] + abs(arr[i] - arr[index])))
                print("MIN \(min1)")
            }
            if index < k {
                prevArray[index] = Int(min1)
            } else {
                for kk in 0 ..< (k - 1) {
                    prevArray[kk] = prevArray[kk + 1]
                }
                prevArray[k - 1] = Int(min1)
            }
        } else {
            prevArray[index] = arr.first ?? 0
        }
        print(prevArray)
    }
    return Int(prevArray.last ?? 0)
}

print(frogJumpKSteps(arr: [10, 20, 30, 10], k: 3))

//MARK: Max Sum with no adjacent element included

// Normal Recursion
func maxSumWithNoAdjacentElementIncluded(arr: [Int]) -> Int {
    var maxSum = INT8_MIN
    let arrCount = arr.count
    
    func intMaxSumWithNoAdjacentElementIncluded(index: Int, currentSum: Int) {
        if maxSum < currentSum { maxSum = Int32(currentSum) }
        if index != arrCount {
            if (index + 2) <= arrCount - 1 {
                for ind in (index + 2) ... (arrCount - 1) {
                    intMaxSumWithNoAdjacentElementIncluded(index: ind, currentSum: currentSum + arr[ind])
                }
            }
        }
    }
    for (index, ele) in arr.enumerated() {
        intMaxSumWithNoAdjacentElementIncluded(index: index, currentSum: ele)
    }
    return Int(maxSum)
}
let currentTime = Date().timeIntervalSince1970
print(maxSumWithNoAdjacentElementIncluded(arr: [2, 1, 4, 9]))
print(Date().timeIntervalSince1970 - currentTime)

//Optimal Recursion - O(n) O(n)

func maxSumWithNoAdjacentElementIncluded1(arr: [Int]) -> Int {
    let arrCount = arr.count

    if arrCount <= 1 { return arr.first ?? 0 }

    var maxSum = INT8_MIN
    var dict: [Int: Int] = [0: arr.first ?? 0]
    
    for (index, ele) in arr.enumerated() {
        var prevMinus2 = 0
        var prevMinus1 = 0

        if index - 2 >= 0 {
            prevMinus2 = dict[index - 2] ?? 0
        }
        if index - 1 >= 0 {
            prevMinus1 = dict[index - 1] ?? 0
        }
        let currentSum = max(ele + prevMinus2, prevMinus1)
        dict[index] = currentSum
        if maxSum < currentSum { maxSum = Int32(currentSum) }
    }
    return Int(maxSum)
}

let currentTime1 = Date().timeIntervalSince1970
print(maxSumWithNoAdjacentElementIncluded1(arr: [2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9]))
print(Date().timeIntervalSince1970 - currentTime1)

//Space optimization

func maxSumWithNoAdjacentElementIncluded2(arr: [Int]) -> Int {
    let arrCount = arr.count

    if arrCount <= 1 { return arr.first ?? 0 }

    var prev: Int = 0
    var prevToPrev: Int = 0
    
    for (index, ele) in arr.enumerated() {
        let tempPrev = max(ele + prevToPrev, prev)
        prevToPrev = prev
        if prev < tempPrev {
            prev = tempPrev
        }
    }
    return Int(prev)
}

let currentTime2 = Date().timeIntervalSince1970
print(maxSumWithNoAdjacentElementIncluded2(arr: [2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9, 2, 1, 4, 9]))
print(Date().timeIntervalSince1970 - currentTime2)


//MARK: Number of unique paths

func numberOfUniquePaths(n: Int) -> Int {
    if n <= 1 { return 1 }

    var arr: [Int] = Array(repeating: 1, count: n)
    
    for i in 1 ..< n {
        for j in 1 ..< n {
            arr[j] = arr[j - 1] + arr[j]
        }
    }
    
    return arr.last ?? 0
}

numberOfUniquePaths(n: 6 )


//MARK: Triangle min sum- top to bottom

func minTriangleSum(arr: [[Int]]) -> Int {
    
    var arrCount = arr.count

    if arrCount <= 1 { return arr.first?.first ?? 0 }
   
    var internalArr = arr.last ?? []

    for (superIndex, subArray) in arr.reversed().enumerated() {
        print(internalArr)
        let currentIndex = arrCount - superIndex - 1
        if currentIndex != 0 {
            let subArrayCount = subArray.count
            for index in 0 ..< subArrayCount - 1 {
                internalArr[index] = arr[currentIndex - 1][index] + min(internalArr[index], internalArr[index + 1])
            }
            print(internalArr)
        } else {
            print(internalArr)
        }
    }
    
    return internalArr.first ?? 0
}

minTriangleSum(arr: [[1], [7, 2], [8, 1, 10], [3, 81, 98, 101], [181, 78, 8, 9, 13]])

//var dpRecArr: [[Bool]] = Array(repeating: Array(repeating: false, count: 5), count: 4)
//func recursionTree(arr: [Int], index: Int, indexArray: [Int], sum: Int) -> Bool {
//    if sum == 0 {
//        return true
//    }
//    if index < 0 {
//        return false
//    }
//    print(dpRecArr)
//    var take: Bool = false
//    if sum >= arr[index] {
//        var indArray = indexArray
//        indArray.append(index)
//        take = recursionTree(arr: arr, index: index - 1, indexArray: indArray, sum: sum - arr[index])
//    }
//    let notTake = recursionTree(arr: arr, index: index - 1, indexArray: indexArray, sum: sum)
//    print(sum)
//    dpRecArr[index][sum] = take || notTake
//    return take || notTake
//}
//
//recursionTree(arr: [1, 2, 13, 4], index: 3, indexArray: [], sum: 4)


func longestCommonSubSequenceCount(str1: [String], str2: [String]) -> Int {
    
    var dpArr: [[Int]] = Array(repeating: Array(repeating: -1, count: str1.count), count: str2.count)
    
    func intLCSCount(index1: Int, index2: Int) -> Int {
        if index1 < 0 || index2 < 0 { return 0 }
        if dpArr[index2][index1] != -1 { return dpArr[index2][index1] }

        if str1[index1] == str2[index2] {
            let lcs1 = 1 + intLCSCount(index1: index1 - 1, index2: index2 - 1)
            if index1 >= 0 || index2 >= 0 {
                dpArr[index2][index1] = lcs1
            }
            return lcs1
        } else {
            let lcs2 = max(intLCSCount(index1: index1 - 1, index2: index2), intLCSCount(index1: index1, index2: index2 - 1))
            if index1 >= 0 || index2 >= 0 {
                dpArr[index2][index1] = lcs2
            }
            return lcs2
        }
    }
    return intLCSCount(index1: str1.count - 1, index2: str2.count - 1)
}

longestCommonSubSequenceCount(str1: ["a", "d", "c", "b", "c"], str2: ["d", "c", "a", "d", "b", "c"])


func printLCSTabulation(dpArr: [[Int]], str1: [String], str2: [String]) -> [String] {
    var i = str1.count
    var j = str2.count
    var lcsArray: [String] = []
    
    while i != 0 && j != 0 {
        if dpArr[j][i] == dpArr[j][i - 1] {
            i = i - 1
        } else if dpArr[j][i] == dpArr[j - 1][i] {
            j = j - 1
        } else {
            lcsArray.append(str1[i - 1])
            j = j - 1
            i = i - 1
        }
    }
    
    return lcsArray.reversed()
}

func printShortestCommonSuperSequence(lcsArr: [String], str1: [String], str2: [String]) -> [String] {
    var ansArr: [String] = []
    var iStr1: Int = 0
    var iStr2: Int = 0

    print("fokofkof")
    print(lcsArr)
    print(str1)
    print(str2)
    for lcsStrEle in lcsArr {
        while iStr1 != str1.count && str1[iStr1] != lcsStrEle {
            ansArr.append(str1[iStr1])
            iStr1 += 1
        }
        iStr1 += 1
        while iStr2 != str2.count && str2[iStr2] != lcsStrEle {
            ansArr.append(str2[iStr2])
            iStr2 += 1
        }
        iStr2 += 1
        ansArr.append(lcsStrEle)
        print(ansArr)
    }
    
    while iStr1 != str1.count {
        ansArr.append(str1[iStr1])
        iStr1 += 1
    }
    while iStr2 != str2.count {
        ansArr.append(str2[iStr2])
        iStr2 += 1
    }

    return ansArr
}

func longestCommonSubSequenceCountTabulation(str1: [String], str2: [String]) -> Int {
    
    var dpArr: [[Int]] = Array(repeating: Array(repeating: 0, count: str1.count + 1), count: str2.count + 1)
    
    for index1 in 1 ... str1.count {
        for index2 in 1 ... str2.count {
            if str1[index1 - 1] == str2[index2 - 1] {
                dpArr[index2][index1] = 1 + dpArr[index2 - 1][index1 - 1]
            } else {
                dpArr[index2][index1] = max(dpArr[index2 - 1][index1], dpArr[index2][index1 - 1])
            }
        }
    }
    print(dpArr)
    print(printLCSTabulation(dpArr: dpArr, str1: str1, str2: str2))
    print(printShortestCommonSuperSequence(lcsArr: printLCSTabulation(dpArr: dpArr, str1: str1, str2: str2), str1: str1, str2: str2))
    return dpArr[str2.count][str1.count]
}

longestCommonSubSequenceCountTabulation(str1: ["a", "d", "c", "b", "c"], str2: ["d", "c", "a", "d", "b", "c"])
longestCommonSubSequenceCountTabulation(str1: ["b", "l", "e", "e", "d"], str2: ["b", "l", "u", "e"])

func minInsertionOrDeletionNeededToMakeStr1ToStr2(str1: [String], str2: [String]) -> Int {
    let lcsCount = longestCommonSubSequenceCountTabulation(str1: str1, str2: str2)
    return str1.count + str2.count - lcsCount
}

minInsertionOrDeletionNeededToMakeStr1ToStr2(str1: ["b", "l", "e", "e", "d"], str2: ["b", "l", "u", "e"])

func longestCommonSubSequenceCountTabulationWithSpaceOptimization(str1: [String], str2: [String]) -> Int {
    var prev: [Int] = Array(repeating: 0, count: str2.count + 1)
    var cur: [Int] = Array(repeating: 0, count: str2.count + 1)
    
    for index1 in 1 ... str1.count {
        for index2 in 1 ... str2.count {
            if str1[index1 - 1] == str2[index2 - 1] {
                cur[index2] = 1 + prev[index2 - 1]
            } else {
                cur[index2] = max(cur[index2 - 1], prev[index2])
            }
        }
        print(cur)
        prev = cur
    }
    return cur[str2.count]
}

longestCommonSubSequenceCountTabulationWithSpaceOptimization(str1: ["a", "d", "c", "b", "c"], str2: ["d", "c", "a", "d", "b", "c"])


func longestCommonSubStringCountTabulationWithSpaceOptimization(str1: [String], str2: [String]) -> Int {
    var prev: [Int] = Array(repeating: 0, count: str2.count + 1)
    var cur: [Int] = Array(repeating: 0, count: str2.count + 1)
    
    var curMax = 0

    for index1 in 1 ... str1.count {
        for index2 in 1 ... str2.count {
            if str1[index1 - 1] == str2[index2 - 1] {
                cur[index2] = 1 + prev[index2 - 1]
                curMax = max(curMax, cur[index2])
            } else {
                cur[index2] = 0
            }
        }
        print(cur)
        prev = cur
    }
    return curMax
}

longestCommonSubStringCountTabulationWithSpaceOptimization(str1: ["a", "d", "c", "b", "c"], str2: ["d", "c", "a", "d", "b", "c"])

extension String {
    subscript (i: Int) -> String {
        return String(self[self.index(self.startIndex, offsetBy: i)])
    }
}

func interleavingString(s1: String, s2: String, s3: String) -> Bool {
    var dpArr = Array(repeating: Array(repeating: false, count: s2.count + 1), count: s1.count + 1)
    dpArr[0][0] = true
    
    for i in 0 ..< s1.count {
        for j in 0 ..< s2.count {
            var s1Pick = false
            if (s1[i] == s3[i + j]) {
                print("duhfi")
                s1Pick = dpArr[i-1][j]
            }
            
            var s2Pick = false
            if (s2[j - 1] == s3[i + j - 1]) {
                s2Pick = dpArr[i][j - 1]
            }
            dpArr[i][j] = s1Pick || s2Pick
        }
    }
    
    print(dpArr)
    return dpArr[s1.count - 1][s2.count - 1]
//    func internalInterleavingString(i: Int, j: Int) -> Bool {
//        if i == 0 && j == 0 {
//            return true
//        }
//                
//        var s1Pick = false
//        if (i != 0) && (s1[i - 1] == s3[i + j - 1]) {
//            s1Pick = internalInterleavingString(i: i - 1, j: j)
//        }
//        
//        var s2Pick = false
//        if (j != 0) && (s2[j - 1] == s3[i + j - 1]) {
//            s2Pick = internalInterleavingString(i: i, j: j - 1)
//        }
//        
//        return s1Pick || s2Pick
//    }
//    
//    return internalInterleavingString(i: s1.count, j: s2.count)
}


interleavingString(s1: "aabcc", s2: "dbbca", s3: "aadbbcbcac")
interleavingString(s1: "a", s2: "b", s3: "ab")
