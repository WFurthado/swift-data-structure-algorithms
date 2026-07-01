import UIKit
import Foundation

var originalString = "Hello, World!"
let stringWithoutFirstCharacter = String(originalString.dropFirst())

print(stringWithoutFirstCharacter)

extension String {
    func getFirstIndex() -> String {
        let index = self.index(self.startIndex, offsetBy: 0)
        return String(self[index])
    }
}

var text = "abc"//.getFirstIndex()

let updatText = String(text.dropFirst())
text.sorted()
print("--- \(text)")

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


//MARK: print all permutations

func printPermutations(current: String, givenString: String) {
    if givenString == "" && current != "" {
        print(current)
    }
    if givenString == "" {
        return
    }
    let firstChar = String(givenString.first!)
    let stringWithoutFirstChar = String(givenString.dropFirst())
    printPermutations(current: current, givenString: stringWithoutFirstChar)
    printPermutations(current: current + firstChar, givenString: stringWithoutFirstChar)
}

printPermutations(current: "", givenString: "abc")

//MARK: print all permutations as Array

func printPermutationsAsArray(current: String, givenString: String) -> [String] {
    if givenString == "" && current != "" {
        return [current]
    }
    if givenString == "" {
        return []
    }
    let firstChar = String(givenString.first!)
    let stringWithoutFirstChar = String(givenString.dropFirst())
    var arr = [String]()
    arr.append(contentsOf: printPermutationsAsArray(current: current, givenString: stringWithoutFirstChar))
    arr.append(contentsOf: printPermutationsAsArray(current: current + firstChar, givenString: stringWithoutFirstChar))
    return arr
}

print(printPermutationsAsArray(current: "", givenString: "abc"))


//MARK: print all permutations as Array - string contains duplicates.
//For this approach to work string duplicates

func printPermutationsDuplicatesArray(current: String, givenString: String) -> [String] {
    if givenString == "" && current != "" {
        return [current]
    }
    if givenString == "" {
        return []
    }
    let firstChar = String(givenString.first!)
    let stringWithoutFirstChar = String(givenString.dropFirst())
    var arr = [String]()
    if !current.contains(firstChar) {
        arr.append(contentsOf: printPermutationsDuplicatesArray(current: current, givenString: stringWithoutFirstChar))
    }
    arr.append(contentsOf: printPermutationsDuplicatesArray(current: current + firstChar, givenString: stringWithoutFirstChar))
    return arr
}

print(printPermutationsDuplicatesArray(current: "", givenString: "abb"))


//MARK: PRINT ALL PERMUTATIONS

func infuseCharacter(input: String, characterToInfuse: Character) -> [String] {
    var result: [String] = []

    for i in 0...input.count {
        var infusedString = input
        infusedString.insert(characterToInfuse, at: infusedString.index(infusedString.startIndex, offsetBy: i))
        result.append(String(infusedString))
    }

    return result
}

func printPermutations(processedString: String, unProcessedString: String) -> [String] {
    if unProcessedString == "" && processedString != "" {
        return [processedString]
    }

    if unProcessedString == "" {
        return []
    }

    let output = infuseCharacter(input: processedString, characterToInfuse: unProcessedString.first!)

    let stringWithoutFirstChar = String(unProcessedString.dropFirst())
    var arr = [String]()
    _ = output.map { arr.append(contentsOf: printPermutations(processedString: $0, unProcessedString: stringWithoutFirstChar)) }

    return arr
}

print(printPermutations(processedString: "", unProcessedString: "abcd"))


//MARK: Old Phone keypad permutations
//let phoneAlpaDict = [2: "abc", 3: "def", 4: "ghi", 5: "jkl", 6: "mno", 7: "pqrs", 8: "tuv", 9: "wxyz"]
//
//func infuseCharacterAtEnd(input: String, stringToInfuse: String) -> [String] {
//    let characters = Array(input)
//    var combinations: [String] = []
//
//    for additionalChar in stringToInfuse {
//        combinations.append(input + String(additionalChar))
//    }
//
//    return combinations
//}
//print(infuseCharacterAtEnd(input: "abc", stringToInfuse: "def"))
//
//func getAllPhoneCombo(phoneNumber: Int) -> [String] {
//    if phoneNumber == 0 {
//        return []
//    }
//
//    if phoneNumber < 10 {
//        return phoneAlpaDict[phoneNumber]?.map { String ($0) } ?? []
//    }
//    
//    while remainingNumber > 0 {
//        let digit = remainingNumber % 10
//        print(digit)
//        remainingNumber /= 10
//    }
//    return []
//}

//MARK: Number of dice rolls with target sum

func numberOfDiceRollsWithTargetSum(sum: Int, currentArray: [Int], remainingArray: [Int]) {
    if sum == 0 {
        print(currentArray)
        return
    }
    
    if remainingArray.count == 0 {
        return
    }
    
    let lastChar = remainingArray.last!
        
    var currentArr = currentArray
    currentArr.append(lastChar)
    if lastChar <= sum {
        numberOfDiceRollsWithTargetSum(sum: sum - lastChar, currentArray: currentArr, remainingArray: remainingArray)
    }
    numberOfDiceRollsWithTargetSum(sum: sum, currentArray: currentArray, remainingArray: remainingArray.dropLast())
}

numberOfDiceRollsWithTargetSum(sum: 10, currentArray: [], remainingArray: [1, 2, 3, 4, 5, 6])


//MARK: Print all maze paths - ONLY RIGHT AND DOWN

func printMazePaths(row: Int, column: Int, currentPath: String) -> [String] {
    if row == 1 && column == 1 {
        return [currentPath]
    }
    var mazepath = [String]()
    if row > 1 {
        mazepath.append(contentsOf: printMazePaths(row: row - 1, column: column, currentPath: currentPath + "R"))
    }
    if column > 1 {
        mazepath.append(contentsOf: printMazePaths(row: row, column: column - 1, currentPath: currentPath + "D"))
    }
    return mazepath
}
print(printMazePaths(row: 3, column: 3, currentPath: ""))

//MARK: Print all maze paths - ONLY RIGHT, DOWN AND DIAGONAL(Cross)

func printMazePathsWithDiagonal(row: Int, column: Int, currentPath: String) -> [String] {
    if row == 1 && column == 1 {
        return [currentPath]
    }
    var mazepath = [String]()
    if row > 1 {
        mazepath.append(contentsOf: printMazePathsWithDiagonal(row: row - 1, column: column, currentPath: currentPath + "R"))
    }
    if column > 1 {
        mazepath.append(contentsOf: printMazePathsWithDiagonal(row: row, column: column - 1, currentPath: currentPath + "D"))
    }
    if row > 1 && column > 1 {
        mazepath.append(contentsOf: printMazePathsWithDiagonal(row: row - 1, column: column - 1, currentPath: currentPath + "C"))
    }
    return mazepath
}
print(printMazePathsWithDiagonal(row: 3, column: 3, currentPath: ""))

//MARK: Print all maze paths - ONLY RIGHT AND LEFT - with obstacles

func printMazePathsWithObstacles(row: Int, column: Int, maze: [[Bool]], currentPath: String) -> [String] {
    let mazeRow = maze.count
    if mazeRow == 0 { return [] }
    let mazeCol = maze.first!.count

    if row == 1 && column == 1 {
        return [currentPath]
    }

    var mazepath = [String]()
    if row > 1 && maze[mazeRow - row][mazeCol - column] {
        mazepath.append(contentsOf: printMazePathsWithObstacles(row: row - 1, column: column, maze: maze, currentPath: currentPath + "R"))
    }
    if column > 1 && maze[mazeRow - row][mazeCol - column] {
        mazepath.append(contentsOf: printMazePathsWithObstacles(row: row, column: column - 1, maze: maze, currentPath: currentPath + "D"))
    }
    return mazepath
}

print(printMazePathsWithObstacles(row: 3, column: 3, maze: [[true, true, true], [true, false, true], [true, true, true]], currentPath: ""))

//MARK: Print all maze paths - ONLY RIGHT AND LEFT AND UP AND DOWN

func printAllMazePaths(row: Int, column: Int, maze: [[Bool]], currentPath: String) -> [String] {
    let mazeRow = maze.count
    if mazeRow == 0 { return [] }
    let mazeCol = maze.first!.count

    if row == 1 && column == 1 {
        return [currentPath]
    }

    var mazepath = [String]()
    if row > 1 && maze[mazeRow - row][mazeCol - column] {
        var maze = maze
        maze[mazeRow - row][mazeCol - column] = false
        mazepath.append(contentsOf: printAllMazePaths(row: row - 1, column: column, maze: maze, currentPath: currentPath + "R"))
        maze[mazeRow - row][mazeCol - column] = true
    }
    if row < mazeRow && maze[mazeRow - row][mazeCol - column] {
        var maze = maze
        maze[mazeRow - row][mazeCol - column] = false
        mazepath.append(contentsOf: printAllMazePaths(row: row + 1, column: column, maze: maze, currentPath: currentPath + "L"))
        maze[mazeRow - row][mazeCol - column] = true
    }
    if column > 1 && maze[mazeRow - row][mazeCol - column] {
        var maze = maze
        maze[mazeRow - row][mazeCol - column] = false
        mazepath.append(contentsOf: printAllMazePaths(row: row, column: column - 1, maze: maze, currentPath: currentPath + "D"))
        maze[mazeRow - row][mazeCol - column] = true
    }
    if column < mazeCol && maze[mazeRow - row][mazeCol - column] {
        var maze = maze
        maze[mazeRow - row][mazeCol - column] = false
        mazepath.append(contentsOf: printAllMazePaths(row: row, column: column + 1, maze: maze, currentPath: currentPath + "U"))
        maze[mazeRow - row][mazeCol - column] = true
    }
    return mazepath
}

print(printAllMazePaths(row: 3, column: 3, maze: [[true, true, true], [true, true, true], [true, true, true]], currentPath: ""))


//MARK: Print all maze paths with Matrix - ONLY RIGHT AND LEFT AND UP AND DOWN

func printAllMazePathsWithMatrix(row: Int, column: Int, currentPath: String, pathMatrix: [[Int]], step: Int) {
    let mazeRow = pathMatrix.count
    if mazeRow == 0 { return }
    let mazeCol = pathMatrix.first!.count

    if row == 1 && column == 1 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        print("\(pathMatrix) \n \(currentPath)")
        pathMatrix[mazeRow - row][mazeCol - column] = 0
        return
    }

    var mazepath = [String]()
    if row > 1 && pathMatrix[mazeRow - row][mazeCol - column] == 0 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        printAllMazePathsWithMatrix(row: row - 1, column: column, currentPath: currentPath + "R", pathMatrix: pathMatrix, step: step + 1)
        pathMatrix[mazeRow - row][mazeCol - column] = 0
    }
    if row < mazeRow && pathMatrix[mazeRow - row][mazeCol - column] == 0 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        printAllMazePathsWithMatrix(row: row + 1, column: column, currentPath: currentPath + "L", pathMatrix: pathMatrix, step: step + 1)
        pathMatrix[mazeRow - row][mazeCol - column] = 0
    }
    if column > 1 && pathMatrix[mazeRow - row][mazeCol - column] == 0 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        printAllMazePathsWithMatrix(row: row, column: column - 1, currentPath: currentPath + "D", pathMatrix: pathMatrix, step: step + 1)
        pathMatrix[mazeRow - row][mazeCol - column] = 0
    }
    if column < mazeCol && pathMatrix[mazeRow - row][mazeCol - column] == 0 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        printAllMazePathsWithMatrix(row: row, column: column + 1, currentPath: currentPath + "U", pathMatrix: pathMatrix, step: step + 1)
        pathMatrix[mazeRow - row][mazeCol - column] = 0
    }
}

printAllMazePathsWithMatrix(row: 3, column: 3, currentPath: "", pathMatrix: [[0, 0, 0], [0, 0, 0], [0, 0, 0]], step: 0)


//MARK: N Queen Problem

func isQueenSafe(pathMatrix: [[Int]], row: Int = 0, col: Int = 0) -> Bool {
    let mazeRow = pathMatrix.count
    
    for i in 0..<row where pathMatrix[i][col] == 1 {
        return false
    }
    
    var r = row
    var c = col

    while r > 0 && c > 0 {
        r -= 1
        c -= 1
        if pathMatrix[r][c] == 1 { return false }
    }
    
    r = row
    c = col
    
    while r > 0 && c < (mazeRow - 1) {
        r -= 1
        c += 1
        if pathMatrix[r][c] == 1 { return false }
    }
    
    return true
}

func printAllNQueens(n: Int, pathMatrix: [[Int]], row: Int = 0) {
    let mazeRow = pathMatrix.count

    if n == 0 {
        print("\(pathMatrix)\n")
        return
    }
    
    for i in 0..<mazeRow {
        if isQueenSafe(pathMatrix: pathMatrix, row: row, col: i) {
            var pathMatrix = pathMatrix
            pathMatrix[row][i] = 1
            printAllNQueens(n: n - 1, pathMatrix: pathMatrix, row: row + 1)
            pathMatrix[row][i] = 0
        }
    }
}

printAllNQueens(n: 4, pathMatrix: [[0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]], row: 0)


//MARK: N Knight Problem

func isKnightSafe(pathMatrix: [[Int]], row: Int = 0, col: Int = 0) -> Bool {
    let mazeRow = pathMatrix.count
    
    var r = row
    var c = col

    if col == mazeRow || row == mazeRow {
        return false
    }

    if r - 1 >= 0 && c - 2 >= 0 {
        if pathMatrix[r - 1][c - 2] == 1 { return false }
    }
    
    if r - 2 >= 0 && c - 1 >= 0 {
        if pathMatrix[r - 2][c - 1] == 1 { return false }
    }

    if r - 1 >= 0 && (c + 2) < (mazeRow) {
        if pathMatrix[r - 1][c + 2] == 1 { return false }
    }

    if r - 2 >= 0 && (c + 1) < (mazeRow) {
        if pathMatrix[r - 2][c + 1] == 1 { return false }
    }
    
    return true
}

func printAllNKnight(n: Int, pathMatrix: [[Int]], row: Int = 0, col: Int = 0) {
    let mazeRow = pathMatrix.count
    
    if n == 0 {
        print("\(pathMatrix)\n")
        return
    }
    
    var pathMatrix = pathMatrix
    
    if col == mazeRow && row == mazeRow {
        return
    }
    
    if col == mazeRow {
        printAllNKnight(n: n, pathMatrix: pathMatrix, row: row + 1, col: 0)
        return
    }

    if isKnightSafe(pathMatrix: pathMatrix, row: row, col: col) {
        pathMatrix[row][col] = 1
        printAllNKnight(n: n - 1 , pathMatrix: pathMatrix, row: row, col: col + 1)
        pathMatrix[row][col] = 0
    }

    printAllNKnight(n: n, pathMatrix: pathMatrix, row: row, col: col + 1)

}

printAllNKnight(n: 4, pathMatrix: [[0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]], row: 0, col: 0)


//MARK: rat in a maze - ONLY RIGHT AND LEFT AND UP AND DOWN

func printAllRatPathsWithMatrix(row: Int, column: Int, currentPath: String, pathMatrix: [[Int]], step: Int) {
    let mazeRow = pathMatrix.count
    if mazeRow == 0 { return }
    let mazeCol = pathMatrix.first!.count

    if row == 1 && column == 1 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        print("\(pathMatrix) \n \(currentPath)")
        pathMatrix[mazeRow - row][mazeCol - column] = 0
        return
    }

    var mazepath = [String]()
    if row > 1 && pathMatrix[mazeRow - row][mazeCol - column] == 0 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        printAllRatPathsWithMatrix(row: row - 1, column: column, currentPath: currentPath + "R", pathMatrix: pathMatrix, step: step + 1)
        pathMatrix[mazeRow - row][mazeCol - column] = 0
    }
    if row < mazeRow && pathMatrix[mazeRow - row][mazeCol - column] == 0 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        printAllRatPathsWithMatrix(row: row + 1, column: column, currentPath: currentPath + "L", pathMatrix: pathMatrix, step: step + 1)
        pathMatrix[mazeRow - row][mazeCol - column] = 0
    }
    if column > 1 && pathMatrix[mazeRow - row][mazeCol - column] == 0 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        printAllRatPathsWithMatrix(row: row, column: column - 1, currentPath: currentPath + "D", pathMatrix: pathMatrix, step: step + 1)
        pathMatrix[mazeRow - row][mazeCol - column] = 0
    }
    if column < mazeCol && pathMatrix[mazeRow - row][mazeCol - column] == 0 {
        var pathMatrix = pathMatrix
        pathMatrix[mazeRow - row][mazeCol - column] = step + 1
        printAllRatPathsWithMatrix(row: row, column: column + 1, currentPath: currentPath + "U", pathMatrix: pathMatrix, step: step + 1)
        pathMatrix[mazeRow - row][mazeCol - column] = 0
    }
}

print("RAT PATHS:: ")
printAllRatPathsWithMatrix(row: 4, column: 4, currentPath: "", pathMatrix: [[0, -1, -1, -1], [0, 0, -1, 0], [0, 0, 0, -1], [-1, 0, 0, 0]], step: 0)


func isNumberPolindrome(_ num: Int) -> Bool {
    let reversedString = String(String(num).reversed())
    return Int(reversedString) ?? 0 == num
}

func printPolindromicPartition(ansString: [Int], inputString: Int) {
    if inputString == 0 {
        print(ansString)
        return
    }
  
    var localInputString = inputString
    var i = 1
    while localInputString != 0 {
        let remainder =  inputString % Int(pow(10.0, Double(i)).rounded())
        localInputString = inputString / Int(pow(10.0, Double(i)).rounded())
        if isNumberPolindrome(remainder) {
            var ansString = ansString
            ansString.append(remainder)
            printPolindromicPartition(ansString: ansString, inputString: inputString / Int(pow(10.0, Double(i)).rounded()))
        }
        i += 1
    }
}
print("printPolindromicPartition:: ")
printPolindromicPartition(ansString: [], inputString: 1122)


func printKthPermutation(number: [Int], k: Int, ans: [Int] = []) {
    if number.count == 1 {
        var intAns = ans
        intAns.append(number.first ?? 0)
        print(intAns)
        return
    }

    var factorialOfNumber: Int = 1
    
    if number.count >= 2 {
        for num in 1 ... number.count - 1 {
            factorialOfNumber *= num
        }
    }

    var intAns = ans
    intAns.append(number[(k / (factorialOfNumber))])
    var intNum = number
    intNum.remove(at: (k / (factorialOfNumber)))
    printKthPermutation(number: intNum, k: (k % (factorialOfNumber)), ans: intAns)
}

printKthPermutation(number: [1, 2, 3, 4], k: 23)
printKthPermutation(number: [1, 2, 3, 4], k: 17)
printKthPermutation(number: [1, 2, 3, 4], k: 0)
