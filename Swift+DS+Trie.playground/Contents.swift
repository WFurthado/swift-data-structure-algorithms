import UIKit

enum CountType {
    case increment
    case decrement
}

struct IndexTuple: Hashable {
    let row: Int
    let col: Int
}

extension String {
    subscript(i: Int) -> String {
        return String(self[index(startIndex, offsetBy: i)])
    }
}

final class TrieNode {
    var links: [String: TrieNode] = [:]
    private var isEnd: Bool = false
    
    private var endIndex: Int = 0
    private var count: Int = 0
    
    func contains(_ str: String) -> Bool {
        links[str] != nil
    }

    func put(_ str: String) {
        links[str] = TrieNode()
    }

    func updateCount(_ countType: CountType = .increment) {
        (countType == .increment) ? (count += 1) : (count -= 1)
    }

    func get(_ str: String) -> TrieNode? {
        links[str]
    }

    func setEnd() {
        isEnd = true
    }

    func updateEndIndex(_ countType: CountType = .increment) {
        countType == .increment ? (endIndex += 1) : (endIndex -= 1)
    }

    func isEndOfWord() -> Bool {
        endIndex > 0
    }

    func getEndIndex() -> Int {
        endIndex
    }

    func getCount() -> Int {
        count
    }
}

final class Trie {
    var root = TrieNode()
    
    func insert(_ word: String) {
        var current = root
        for char in word {
            let str = String(char)
            if !current.contains(str) {
                current.put(str)
            }
            if let next = current.get(str) {
                current = next
            }
            current.updateCount(.increment)
            print("\(str) \(current.getCount()) \(current.getEndIndex())")
        }
        current.setEnd()
        current.updateEndIndex(.increment)
        print("word : \(word) \(current.getCount()) \(current.getEndIndex())")
        print("------")
    }

    func search(_ word: String) -> Bool {
        var current = root
        for char in word {
            let str = String(char)
            guard let next = current.get(str) else {
                return false
            }
            current = next
        }
        return current.isEndOfWord()
    }

    // Starts with Prefix
    func startsWith(_ prefix: String) -> Bool {
        var current = root
        for char in prefix {
            let str = String(char)
            guard let next = current.get(str) else {
                return false
            }
            current = next
        }
        return true
    }

    // Count Of a Word
    func countOfAWord(_ word: String) -> Int {
        var current = root
        for char in word {
            let str = String(char)
            guard let next = current.get(str) else {
                return 0
            }
            current = next
        }
        return current.getEndIndex()
    }

    // Number Count with Prefix
    func countWithPrefix(_ word: String) -> Int {
        var current = root
        for char in word {
            let str = String(char)
            guard let next = current.get(str) else {
                return 0
            }
            current = next
        }
        return current.getCount()
    }

    func erase(_ word: String) {
        var current = root
        if word.isEmpty { return }
        
        guard let firstLetter = word.first, current.get(String(firstLetter)) != nil else { return }

        for char in word {
            let str = String(char)

            guard let next = current.get(str) else { return }

            next.updateCount(.decrement)
            print("\(str) \(next.getCount()) \(next.getEndIndex())")
            current = next
        }
        current.setEnd()
        current.updateEndIndex(.decrement)
        print("word : \(word) \(current.getCount()) \(current.getEndIndex())")
        print("------")
    }

    // Word With All Prefixes
    func isWordWithAllPrefixes(_ word: String) -> Bool {
        var current = root
        for char in word {
            let str = String(char)
            guard let next = current.get(str), next.getEndIndex() != 0 else {
                return false
            }
            current = next
        }
        return true
    }
    
    // Longest Word With All Prefixes
    func longestWordWithAllPrefixes(_ words: [String]) -> String {
        var longestTillNow: Int = 0
        var longestWord: String = ""
        var current = root
        
        for word in words {
            var current = root
            if isWordWithAllPrefixes(word), word.count > longestTillNow {
                longestTillNow = word.count
                longestWord = word
            }
        }
        
        return longestWord
    }

    // Print all substring of a word
    func printAllSubstring(of word: String) -> [String] {
        var ans: [String] = []
        var temp: String = ""
        //abab --> abab, bab, ab, b
        for i in 0..<word.count {
            temp = ""
            let newStr = String(word[word.index(word.startIndex, offsetBy: i)..<word.endIndex])
            var current = root
            for char in newStr {
                let str = String(char)
                if !current.contains(str) {
                    current.put(str)
                    temp += str
                    ans.append(temp)
                }
                if let next = current.get(str) {
                    current = next
                }
            }
        }
        return ans
    }

    // WIP
    func maxXOROfNumbers(numArray: [Int]) -> Int {
        var ans = 0
        var ansTemp: Int = 0
        
        for (index, num) in numArray.enumerated() {
            var remNum = num
            var current = root

            for j in 0 ..< 4 {
                let rem = remNum % 2
                remNum = remNum / 2
                
                if current.contains(rem == 0 ? "1" : "0") {
                    ansTemp += Int(pow(Double(2), Double(j)))
                    if let next = current.get(rem == 0 ? "1" : "0") {
                        current = next
                    }
                } else {
                    if let next = current.get(rem == 0 ? "0" : "1") {
                        current = next
                    }
                }
            }
            
            if ansTemp > ans {
                ans = ansTemp
                ansTemp = 0
            }
        }
        return ans
    }
}

// Word Search 2
func exist(_ board: [[String]], trieRoot: TrieNode) -> [String] {
    var indexes = Set<IndexTuple>()
    var ansArray: [String] = []
    
    func isPresent(i: Int, j: Int, trieRoot: TrieNode, wordsTillNow: String) {
        if indexes.contains(IndexTuple(row: i, col: j)) {
            return
        }
                
        if (i < 0 || j < 0 || i >= board.count || j >= (board.first?.count ?? 0)) || !(trieRoot.contains(board[i][j])) {
            indexes.remove(IndexTuple(row: i, col: j))
            return
        }

        if let next = trieRoot.get(board[i][j]) {
            if next.isEndOfWord() {
                ansArray.append(wordsTillNow + board[i][j])
                return
            }

            indexes.insert(IndexTuple(row: i, col: j))
            
            isPresent(i: i-1, j: j, trieRoot: next, wordsTillNow: wordsTillNow + board[i][j])
            isPresent(i: i, j: j-1, trieRoot: next, wordsTillNow: wordsTillNow + board[i][j])
            isPresent(i: i, j: j+1, trieRoot: next, wordsTillNow: wordsTillNow + board[i][j])
            isPresent(i: i+1, j: j, trieRoot: next, wordsTillNow: wordsTillNow + board[i][j])
            
            indexes.remove(IndexTuple(row: i, col: j))
        }
    }
            
    for i in 0 ..< board.count {
        for j in 0 ..< (board.first?.count ?? 0) {
            isPresent(i: i, j: j, trieRoot: trieRoot, wordsTillNow: "")
        }
    }
    
    return ansArray
}


// ADD and Search word

func addAndSearchWord(_ word: String, _ index: Int, _ trieRoot: TrieNode?) -> Bool {
    
    if index == word.count {
        return trieRoot?.isEndOfWord() ?? false
    }
    
    if trieRoot?.contains(word[index]) ?? false {
        return addAndSearchWord(word, index + 1, trieRoot?.get(word[index]))
    } else if word[index] == ".", let links = trieRoot?.links {
        for link in links {
            return addAndSearchWord(word, index + 1, link.value)
        }
    } else {
        return false
    }
    return false
}


var trie1 = Trie()

trie1.insert("apple")
trie1.insert("banana")
trie1.insert("apple")
trie1.insert("apps")
trie1.insert("app")

print(trie1.search("apple"))
print(trie1.search("banana")) 
print(trie1.search("app")) 
print(trie1.search("apps")) 
print(trie1.search("appss")) 

print(trie1.startsWith("app"))
print(trie1.countWithPrefix("app"))

print(trie1.countOfAWord("apple"))

trie1.erase("apple")

print(trie1.countOfAWord("apple"))
print(trie1.startsWith("app"))
print(trie1.countWithPrefix("a"))


//MARK: Longest Word With All Prefixes

var trie2 = Trie()
let words = ["n", "ni", "nin", "ninj", "ninja", "ninga"]

for word in words {
    trie2.insert(word)
}

print(trie2.longestWordWithAllPrefixes(words))

//MARK: Print all substrings

var trie3 = Trie()
print(trie3.printAllSubstring(of: "abab"))

print("------")

var trie4 = Trie()
trie4.insert("0111")
trie4.insert("1000")
trie4.insert("0010")

print(trie4.maxXOROfNumbers(numArray: [6, 8]))


var words1 = ["ape", "app", "ace", "ball", "dog"]

var trie5 = Trie()

for word in words1 {
    trie5.insert(word)
}

trie5.countOfAWord("ape")

print(exist([["a", "c", "b"], ["p", "e", "a"], ["p", "l", "l"]], trieRoot: trie5.root))


var addAndInsertTrie6 = Trie()

//[[],["bad"],["dad"],["mad"],["pad"],["bad"],[".ad"],["b.."]]

addAndInsertTrie6.insert("bad")
addAndInsertTrie6.insert("dad")
addAndInsertTrie6.insert("mad")
addAndInsertTrie6.insert("madmax")

addAndSearchWord("pad", 0, addAndInsertTrie6.root)
addAndSearchWord("bad", 0, addAndInsertTrie6.root)
addAndSearchWord(".ad", 0, addAndInsertTrie6.root)
addAndSearchWord("b.", 0, addAndInsertTrie6.root)
addAndSearchWord("b..", 0, addAndInsertTrie6.root)
addAndSearchWord("madm", 0, addAndInsertTrie6.root)
addAndSearchWord("madmax", 0, addAndInsertTrie6.root)




final class TrieNode1 {
    var children: [Character: TrieNode1] = [:]
    var topK: [String] = []   // stores up to K most frequent sentences
}

final class TopKSearch {
    private let root = TrieNode1()
    private var counts: [String: Int] = [:]
    private let K: Int

    init(k: Int) {
        self.K = k
    }

    // Insert or update a sentence with its frequency
    func insert(_ sentence: String) {
        counts[sentence, default: 0] += 1
        var node = root
        for ch in sentence {
            if node.children[ch] == nil { node.children[ch] = TrieNode1() }
            node = node.children[ch]!
            updateTopK(for: node, sentence)
        }
    }

    // Search top K sentences for a given prefix
    func search(_ prefix: String) -> [String] {
        var node = root
        for ch in prefix {
            guard let next = node.children[ch] else { return [] }
            node = next
        }
        return node.topK
    }

    // Maintain node.topK sorted by (freq desc, lex asc)
    private func updateTopK(for node: TrieNode1, _ sentence: String) {
        if !node.topK.contains(sentence) {
            node.topK.append(sentence)
        }
        node.topK.sort {
            if counts[$0]! == counts[$1]! {
                return $0 < $1   // lexicographic tiebreak
            } else {
                return counts[$0]! > counts[$1]!
            }
        }
        if node.topK.count > K { node.topK.removeLast() }
    }
}

let system = TopKSearch(k: 3)

// Initial sentences
system.insert("i love you")
system.insert("island")
system.insert("i love leetcode")
system.insert("ironman")

// Add extra frequencies
for _ in 0..<4 { system.insert("i love you") } // +4 (total 5)
for _ in 0..<2 { system.insert("island") }     // +2 (total 3)
for _ in 0..<1 { system.insert("i love leetcode") } // +1 (total 2)
for _ in 0..<1 { system.insert("ironman") }    // +1 (total 2)

// Queries
print(system.search("i"))
// -> ["i love you", "island", "i love leetcode"]
print(system.search("ir"))
// -> ["ironman"]
print(system.search("i l"))
// -> ["i love you", "i love leetcode"]
