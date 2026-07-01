import UIKit

var greeting = "Hello, playground"


//Word Search 1

struct IndexTuple: Hashable {
    let row: Int
    let col: Int
}

extension String {
    subscript(i: Int) -> Character {
        return self[index(startIndex, offsetBy: i)]
    }

    subscript(range: Range<Int>) -> String {
        guard !range.isEmpty else {
            return ""
        }
        guard range.lowerBound >= 0 && range.upperBound <= count else {
            return ""
        }
        let lowerBound = index(startIndex, offsetBy: range.lowerBound)
        let upperBound = index(startIndex, offsetBy: range.upperBound)
        return String(self[lowerBound..<upperBound])
    }
}

func exist(_ board: [[String]], _ word: String) -> Bool {
    var indexes = Set<IndexTuple>()
    
    func isPresent(i: Int, j: Int, index: Int) -> Bool {
        if index == word.count {
            return true
        }
        
        if indexes.contains(IndexTuple(row: i, col: j)) {
            return false
        }
        
        if (i < 0 || j < 0 || i >= board.count || j >= (board.first?.count ?? 0)) || (board[i][j] != String(word[index])) {
            indexes.remove(IndexTuple(row: i, col: j))
            return false
        }
        
        indexes.insert(IndexTuple(row: i, col: j))

        let isPresentt = isPresent(i: i-1, j: j, index: index + 1) || isPresent(i: i, j: j-1, index: index + 1) || isPresent(i: i, j: j+1, index: index + 1) || isPresent(i: i+1, j: j, index: index + 1)
        
        indexes.remove(IndexTuple(row: i, col: j))

        return isPresentt
    }
    
    var isPresentt = false
    
    for i in 0 ..< board.count {
        for j in 0 ..< (board.first?.count ?? 0) {
            if board[i][j] == String(word[0]) {
                isPresentt = isPresent(i: i, j: j, index: 0)
                if isPresentt {
                    return true
                }
            }
        }
    }
    
    
    return false
}


print(exist([["A", "B", "C", "E"], ["S", "E", "C", "D"], ["A", "D", "E", "E"], ["A", "D", "E", "S"]], "ABCCEDDES"))
print(exist([["A", "B", "C", "E"], ["S", "E", "C", "D"], ["A", "D", "E", "E"], ["A", "D", "E", "S"]], "ABCCEDDZS"))
print(exist([["A", "B", "C", "E"], ["S", "E", "C", "D"], ["A", "D", "E", "E"], ["A", "D", "E", "S"]], "ABCC"))
print(exist([["A", "B", "C", "E"], ["S", "E", "C", "D"], ["A", "D", "E", "E"], ["A", "D", "E", "S"]], "ABCCEDTES"))


//SafeQueen

let numberOfQueen = 4

func isSafeQueen(_ row: Int, _ col: Int, _ queen: [[String]]) -> Bool {
    // Check ↑ column
    for i in 0..<row {
        if queen[i][col] == "Q" {
            return false
        }
    }

    // Check ↖️ upper-left diagonal
    var i = row - 1, j = col - 1
    while i >= 0 && j >= 0 {
        if queen[i][j] == "Q" { return false }
        i -= 1; j -= 1
    }

    // Check ↗️ upper-right diagonal
    i = row - 1; j = col + 1
    while i >= 0 && j < numberOfQueen {
        if queen[i][j] == "Q" { return false }
        i -= 1; j += 1
    }

    return true
}

func solveNQueens(_ i: Int, _ queen: inout [[String]], remQueen: Int) {
    
    if remQueen == 0 {
        print(queen)
        return
    }
    
    for j in 0 ..< numberOfQueen {
        if isSafeQueen(i, j, queen) {
            queen[i][j] = "Q"
            solveNQueens(i + 1, &queen, remQueen: remQueen-1)
            queen[i][j] = "."
        }
    }
}

var board: [[String]] = Array(repeating: Array(repeating: ".", count: numberOfQueen), count: numberOfQueen)
solveNQueens(0, &board, remQueen: numberOfQueen)


// Word Break

func wordSerch(word: String, words: [String]) -> Bool {
    
    var memDict = [Int: Bool]()
    memDict[-1] = true
    let wordCount = word.count
    
    func internalWordSearch(startIndex: Int) -> Bool {
        if startIndex >= wordCount {
            return memDict[wordCount - 1] ?? false
        }
        
        for word1 in words where (word1.count - 1) <= startIndex {
            let wordCount = word1.count
            if word[startIndex - wordCount + 1 ..< (startIndex + 1)] == word1 && (memDict[startIndex - wordCount] ?? false) {
                memDict[startIndex] = true
            }
        }
        
        return internalWordSearch(startIndex: startIndex + 1)
    }
    
    
    return internalWordSearch(startIndex: 0)
}


wordSerch(word: "applepenapple", words: ["apple","pen"])
wordSerch(word: "applepenapple", words: ["apple","lepena", "pple"])
wordSerch(word: "leetcode", words: ["leet", "meet", "code"])
wordSerch(word: "applepenapple", words: ["apple1","pen"])


// Word search 2


func wordSerch2(word: String, words: [String]) -> [String] {
    var output: [String] = []
    var memDict = [Int: [Int]]()
    memDict[-1] = [-2]

    let wordCount = word.count
    
    func internalWordSearch(startIndex: Int) {
        if startIndex >= wordCount {
            return
        }
        memDict[startIndex] = []
        for word1 in words where (word1.count - 1) <= startIndex {
            let wordCount = word1.count
            if word[startIndex - wordCount + 1 ..< (startIndex + 1)] == word1 && (memDict[startIndex - wordCount]?.count ?? 0 > 0) {
                memDict[startIndex]?.append(startIndex - wordCount)
            }
        }
        
        internalWordSearch(startIndex: startIndex + 1)
    }
    
    internalWordSearch(startIndex: 0)
    
    print(memDict)
    if !(memDict[wordCount - 1]?.isEmpty ?? true) {
        func printOutput(str: String, index: Int) {
            if index == -1 {
                output.append(str)
                return
            }
            
            for i in memDict[index] ?? [] {
                let str1 = word[(i+1) ..< index+1]
                printOutput(str: [str1, str].filter{ $0.isEmpty == false }.joined(separator: " "), index: i)
            }
        }
        printOutput(str: "", index: wordCount - 1)
    }

    return output
}

print(wordSerch2(word: "catsanddog", words: ["cat", "cats", "and", "sand", "dog", "an", "ddog"]))
print(wordSerch2(word: "catsanddog", words: ["cat", "cats", "and", "sand", "dog"]))
