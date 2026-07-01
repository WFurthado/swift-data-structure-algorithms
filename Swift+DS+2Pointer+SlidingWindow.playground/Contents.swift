import UIKit

//MARK: Max consecutive Sub Array Count

func maxSubArrayCount(arr: [Int], k: Int) -> Int {
    let arrCount = arr.count
    if arrCount == 0 { return 0 }

    var sum = 0
    var l = 0
    var r = 0
    var currentMax = 0
    
    
    while r < arrCount  {
        if sum <= k {
            sum = sum + arr[r]

            if sum <= k {
                if currentMax < (r - l + 1) {
                    currentMax = (r - l + 1)
                }
            }
            
            r = r + 1
        } else {
            sum = sum - arr[l]
            l = l + 1
            
            if l > r {
                r = l
            }
        }
    }
    return currentMax
}


let maxSubArrayCountArr = [2, 5, 1, 7, 10]

print(maxSubArrayCount(arr: maxSubArrayCountArr, k: 14))


//MARK: Longest substring without repeating characters

let stringArr1 = ["c", "a", "d", "b", "z", "a", "b", "c", "d", "y"]
//let stringArr1 = ["c", "c", "c", "c"]
//let stringArr1 = ["c"]
//let stringArr1: [String] = []

func longestSubstringWithoutRepeatingCharacters(stringArr: [String]) -> Int {
    let arrCount = stringArr.count

    if arrCount == 0 { return 0 }

    var l = 0
    var r = 0
    var currentMax = 0

    var charDict = [String: Int]()
    
    while r < arrCount  {
        if let char = charDict[stringArr[r]], char >= l {
            if currentMax < r - l {
                currentMax = r - l
            }
            l = char + 1
        }
        charDict[stringArr[r]] = r
        r = r + 1
    }
    
    if currentMax < r - l {
        currentMax = r - l
    }

    return currentMax
}

print(longestSubstringWithoutRepeatingCharacters(stringArr: stringArr1))

//MARK: Longest Substring With At Most K Distinct Characters
//MARK: Fruit Into Baskets - same approach

let stringArr2 = ["a", "a", "a", "b", "b", "c", "c", "c", "c", "d"]
//let stringArr2 = ["c", "d", "b", "d"]
//let stringArr2 = ["c"]
//let stringArr2: [String] = []

func longestSubstringWithAtMostKDistinctCharacters(stringArr: [String], k: Int) -> Int {
    let arrCount = stringArr.count

    if arrCount == 0 { return 0 }

    var l = 0
    var r = 0
    var currentMax = 0

    var charDict = [String: Int]()
    
    while r < arrCount  {
        print(" LLL \(l) \(r)")
        if let countChar = charDict[stringArr[r]] {
            charDict[stringArr[r]] = countChar + 1
        } else {
            charDict[stringArr[r]] = 1
        }
        if charDict.keys.count > k {
            charDict[stringArr[l]] = (charDict[stringArr[l]] ?? 0) - 1
            if charDict[stringArr[l]] == 0 {
                charDict.removeValue(forKey: stringArr[l])
            }
            l += 1
            r += 1
        } else {
            if currentMax < r - l + 1 {
                currentMax = r - l + 1
            }
            r += 1
        }
    }
    
    return currentMax
}

print(longestSubstringWithAtMostKDistinctCharacters(stringArr: stringArr2, k: 2))


//MARK: Number of substring containing all characters

let stringArr3 = ["b", "b", "a", "c", "b", "a"]
//let stringArr3 = ["a", "b", "b", "c"]
//let stringArr3 = ["c"]
//let stringArr3: [String] = []

func getNumberOfSubstringContainingAllCharacters(stringArr: [String], k: Int) -> Int {
    let arrCount = stringArr.count

    if arrCount == 0 { return 0 }

    var l = 0
    var r = 0
    var currentMax = 0

    var charDict = [String: Int]()
    
    while r < arrCount  {
        if let countChar = charDict[stringArr[r]] {
            charDict[stringArr[r]] = countChar + 1
        } else {
            charDict[stringArr[r]] = 1
        }
        
        if charDict.keys.count == k {
            currentMax = currentMax + (arrCount - r)
            
            while charDict.keys.count == k {
                charDict[stringArr[l]] = (charDict[stringArr[l]] ?? 0) - 1
                if charDict[stringArr[l]] == 0 {
                    charDict.removeValue(forKey: stringArr[l])
                }
                if charDict.keys.count == k {
                    currentMax = currentMax + (arrCount - r)
                }
                l += 1
            }
        }
        r += 1
    }
    
    return currentMax
}

print(getNumberOfSubstringContainingAllCharacters(stringArr: stringArr3, k: 3))


//MARK: Longest Repeating Character Replacement

let stringArr4 = ["b", "b", "a", "c", "b", "a", "c", "c", "c"]
//let stringArr4 = ["a", "b", "b", "c"]
//let stringArr4 = ["c"]
//let stringArr4: [String] = []

func getLongestRepeatingCharacterReplacement(stringArr: [String], k: Int) -> Int {
    let arrCount = stringArr.count

    if arrCount == 0 { return 0 }

    var l = 0
    var r = 0
    var currentMax = 0

    var charDict = [String: Int]()
    
    while r < arrCount  {
        print(" LLL \(l) \(r)")
        if let countChar = charDict[stringArr[r]] {
            charDict[stringArr[r]] = countChar + 1
        } else {
            charDict[stringArr[r]] = 1
        }
        if charDict.keys.count > 1 {
            let max = charDict.values.max() ?? 0
            if (r - l + 1) - max <= k {
                if currentMax < r - l + 1 {
                    currentMax = r - l + 1
                }
            } else {
                charDict[stringArr[l]] = (charDict[stringArr[l]] ?? 0) - 1
                if charDict[stringArr[l]] == 0 {
                    charDict.removeValue(forKey: stringArr[l])
                }
                l += 1
            }
        } else {
            if currentMax < r - l + 1 {
                currentMax = r - l + 1
            }
        }
        r += 1
    }
    
    return currentMax
}

print(getLongestRepeatingCharacterReplacement(stringArr: stringArr4, k: 2))

//MARK: Count subarray sum equals k

let intArr1 = [1, 2, 3, -3, 1, 1, 1, 4, 2, -3]
//let intArr1 = [1, 2, 3]
//let intArr1 = [1]
//let intArr1 = [3]
//let intArr1: [Int] = []

func countSubarraySumEqualsK(intArr: [Int], k: Int) -> Int {
    let arrCount = intArr.count

    if arrCount == 0 { return 0 }

    var r = 0
    var currentCount = 0

    var charDict = [Int: Int]()
    charDict[0] = 1
    var currentSum: Int = 0
    
    while r < arrCount  {
        let current = intArr[r]
        currentSum = currentSum + current
        if let countChar = charDict[currentSum - k] {
            currentCount += countChar
        } else if k == current {
            currentCount += 1
        }
        if let countChar = charDict[currentSum] {
            charDict[currentSum] = countChar + 1
        } else {
            charDict[currentSum] = 1
        }
        r += 1
    }
    
    return currentCount
}

print(countSubarraySumEqualsK(intArr: intArr1, k: 3))

//MARK: Kadane's algo
// max subarray sum
let intArr2 = [-2, -3, 4, -1, -2, 1, 5, -3]

func maxSubarraySum(arr: [Int]) -> Int {
    if arr.count < 0 { return 0 }
    
    var maxSum = Int.min
    var currSum = 0
    var lastStart = 0
    var start = 0
    var end = 0
    
    for (index, element) in arr.enumerated() {
        currSum = currSum + element
        
        if currSum > maxSum {
            maxSum = currSum
            end = index
            start = lastStart
        }
        if currSum <= 0 {
            currSum = 0
            lastStart = index + 1
        }
    }
    
    print("KADANE's Range : arr[\(start)] to arr[\(end)]")
    return maxSum
}

print(maxSubarraySum(arr: intArr2))


//MARK: print spiral matrix

func printSpiralMatrix(row: Int) {
    var k = 0
    var l = row - 1
    
    var i = 0
    var j = 0
    
    while k != l {
        for jj in k ... l {
            j = jj
            print("\(i)\(jj)")
        }
        for ii in (k + 1) ... l {
            i = ii
            print("\(ii)\(j)")
        }
        for jj in (k ... (l - 1)).reversed() {
            j = jj
            print("\(i)\(jj)")
        }
        for ii in ((k + 1) ... (l - 1)).reversed() {
            i = ii
            print("\(ii)\(j)")
        }
        k = k + 1
        l = l - 1
    }
    print("\(k)\(l)")
}

printSpiralMatrix(row: 5)

//MARK: Pascal Triangle

//MARK: get element - Pascal Triangle
func getPascalElement(at row: Int, column: Int) -> Int {
    if row == 1 || column == 1 { return 1 }
    
    var ans = 1
    
    for i in 1 ... (column - 1) {
        ans = ans * (row - i)
        ans = ans / i
    }
        
    return ans
}

let pascalRow = 6
let pascalCol = 5

print("PASCAL AT \(pascalRow) \(pascalCol) : \(getPascalElement(at: pascalRow, column: pascalCol))")

//MARK: print one row element - Pascal Triangle

func getPascal(at row: Int) -> [Int] {
    if row == 1 { return [1] }
    
    var ans: [Int] = [1]
    var last: Int = 1
    
    for i in 1 ... (row - 1) {
        last = last * (row - i) / i
        ans.append(last)
    }
        
    return ans
}

print(getPascal(at: 7))

func printPascalTriangle(of row: Int) {
    for i in 1...row {
        for space in 0 ... (row - i) {
            print(" ", terminator: "")
        }
        for ele in getPascal(at: i) {
            print(ele, terminator: " ")
        }
        print("")
    }
}

printPascalTriangle(of: 10)


func lpsArrayCreation(arr: [String]) -> [Int] {
    let arrLength = arr.count

    if arrLength == 0 { return [] }

    var lps: [Int] = []
    
    lps.append(0)
    
    var j = 1
    var len = 0
    
    while j < arrLength {
        if arr[len] == arr[j] {
            lps.append(len + 1)
            j += 1
            len += 1
        } else if len == 0 {
            lps.append(0)
            j += 1
        } else {
            len = lps[len - 1]
        }
    }
    
    return lps
}

lpsArrayCreation(arr: ["a", "a", "a", "b", "c", "c", "a", "a", "a", "b"])
lpsArrayCreation(arr: ["a", "a", "a", "b", "c", "c", "a", "a", "b"])
lpsArrayCreation(arr: ["a", "b", "c", "b", "a", "b", "a", "a", "b", "c"])


func KMPAlogorithm(a: [String], b: [String]) -> Bool {
    var lpsArray: [Int] = []
    lpsArray = lpsArrayCreation(arr: b)
    
    var i = 0
    var j = -1
    var gotAns: Bool = false

    while i < a.count {
        let jj = j + 1

        if b[jj] == a[i] {
            i += 1
            j += 1
            if j == (b.count - 1) {
                gotAns = true
                break
            }
        } else if j == -1 {
            i += 1
        } else {
            j = lpsArray[j] - 1
        }
    }
    return gotAns
}

KMPAlogorithm(a: ["a", "a", "a", "b", "c", "c", "a", "a", "a", "b"], b: ["a", "a", "b"])
KMPAlogorithm(a: ["a", "a", "a", "b", "c", "c", "a", "a", "a", "b"], b: ["a", "a", "d"])
KMPAlogorithm(a: ["a", "a", "a", "b", "c", "c", "a", "a", "a", "b"], b: ["c", "c", "a"])


func rabinKarpAlgo(text: [String], pattern: [String]) -> Bool {
    var patternDict = ["a": 1, "b": 2, "c": 3, "d": 4, "e": 5, "f": 6, "g": 7, "h": 8, "i": 9, "j": 10]

    func getHashValue(of text: [String]) -> Int {
        var hashValue = 0
        for (index, char) in text.enumerated().reversed() {
            hashValue += (patternDict[char] ?? 0) * Int(pow(10, Double(index)))
        }
        return hashValue
    }
    
    let textCount = text.count
    let patternCount = pattern.count
    
    if textCount < patternCount {
        return false
    }

    var textHash = getHashValue(of: pattern)
    
    var i = 0

    var currentHash = getHashValue(of: Array(text[0..<patternCount]))

    while i < (textCount - patternCount) {
        if currentHash == textHash && (Array(text[i..<(i+patternCount)]) == pattern) {
            return true
        } else {
            currentHash = (currentHash - (patternDict[text[i]] ?? 0) * Int(pow(10, Double(patternCount - 1)))) * 10 + (patternDict[text[i+patternCount]] ?? 0)
            i += 1
        }
    }

    return false
}

rabinKarpAlgo(text: ["a", "a", "a", "b", "c", "c", "a", "a", "a", "b"], pattern: ["a", "a", "b"])
rabinKarpAlgo(text: ["a", "a", "a", "b", "c", "c", "a", "a", "a", "b"], pattern: ["a", "a", "d"])
rabinKarpAlgo(text: ["a", "a", "a", "b", "c", "c", "a", "a", "a", "b"], pattern: ["c", "c", "a"])



extension String {
    subscript(_ i: Int) -> String? {
        guard i >= 0, i < self.count else { return nil }
        return String(self[index(startIndex, offsetBy: i)])
    }
}
func numberOFSubstringWithAllChars(givenStr: String, numberOfChars: Int) -> Int {
    var count = 0
    
    let strCount = givenStr.count

    var i = 0
    var j = 0
    
    var dict: [String: Int] = [:]
    
    while j < givenStr.count {
        let str = givenStr[j] ?? ""
        
        dict[str, default: 0] += 1
        
        while dict.keys.count == numberOfChars {
            count += (strCount - j)
            
            if let str = givenStr[i], let strCount = dict[str] {
                if strCount == 1 {
                    dict.removeValue(forKey: str)
                } else {
                    dict[str]! -= 1
                }
            }
            i += 1
        }
        j += 1
    }
        
    return count
}

numberOFSubstringWithAllChars(givenStr: "bbacba", numberOfChars: 3)


//func isS1SubstringOfS2(_ s1: String, _ s2: String) -> Bool {
//    guard !s1.isEmpty else { return true }
//    guard !s2.isEmpty else { return false }
//    
//    var s1Index = s1.startIndex
//    var s2Index = s2.startIndex
//    
//    var dict: [String: Int] = [:]
//    
//    for i in s1 {
//        dict[String(i), default: 0] += 1
//    }
//    
//    let backUpDict = dict
//    
//    var i = 0
//    var j = 0
//    
//    while j < s2.count {
//        if let str = s2[j], let count = dict[str], count > 0 {
//            
//        } else {
//            j += 1
//            i = j
//            dict = backUpDict
//        }
//    }
//    
//    return false
//}
