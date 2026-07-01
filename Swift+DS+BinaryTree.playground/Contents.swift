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

var stack1 = Stack<Int>()
stack1.push(ele: 1)
stack1.push(ele: 2)
stack1.push(ele: 3)
stack1.push(ele: 4)
stack1.count()
stack1.pop()
stack1.peek()
stack1.push(ele: 4)
stack1.count()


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

var queue1 = Stack<Int>()
queue1.push(ele: 1)
queue1.push(ele: 2)
queue1.push(ele: 3)
queue1.push(ele: 4)
queue1.count()
queue1.pop()
queue1.peek()
queue1.push(ele: 4)
queue1.count()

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

var queueUsingStack1 = QueueUsingStack<Int>()
queueUsingStack1.push(ele: 1)
queueUsingStack1.count()
queueUsingStack1.push(ele: 2)
queueUsingStack1.count()
queueUsingStack1.push(ele: 3)
queueUsingStack1.count()
queueUsingStack1.push(ele: 4)
queueUsingStack1.count()
print(queueUsingStack1.pop() ?? 0)
queueUsingStack1.count()
print(queueUsingStack1.pop() ?? 0)
queueUsingStack1.count()
print(queueUsingStack1.pop() ?? 0)
queueUsingStack1.count()
print(queueUsingStack1.pop() ?? 0)
queueUsingStack1.count()
print(queueUsingStack1.pop() ?? 0)
queueUsingStack1.count()

//MARK: BINARY TREE
class TreeNode<T> {
    
    var data: T
    var leftNode: TreeNode?
    var rightNode: TreeNode?
    
    init(data: T,
         leftNode: TreeNode? = nil,
         rightNode: TreeNode? = nil) {
        self.data = data
        self.leftNode = leftNode
        self.rightNode = rightNode
    }
}

func inorder<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) {
    guard let node = node else { return }
    inorder(node.leftNode)
    print("\(node.data)", terminator: " ")
    inorder(node.rightNode)
}

func preorder<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) {
    guard let node = node else { return }
    print("\(node.data)", terminator: " ")
    preorder(node.leftNode)
    preorder(node.rightNode)
}

func postorder<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) {
    guard let node = node else { return }
    postorder(node.leftNode)
    postorder(node.rightNode)
    print("\(node.data)", terminator: " ")
}

var levelOrderQueue = Queue<TreeNode<Int>>()
func levelOrder<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) {
    guard let _ = node else { return }
    if let data = node?.data {
        print("\(data)", terminator: " ")
    }
    if let leftNode = node?.leftNode {
        levelOrderQueue.push(ele: leftNode as! TreeNode<Int>)
    }
    if let rightNode = node?.rightNode {
        levelOrderQueue.push(ele: rightNode as! TreeNode<Int>)
    }
    if levelOrderQueue.count() > 0 {
        levelOrder(levelOrderQueue.pop())
    }
}

func averageOfEachlevel<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) -> [Double]? {
    guard let _ = node else { return nil }
    var result = [Double]()
    if let data = node?.data {
        print("\(data)", terminator: " ")
        levelOrderQueue.push(ele: node as! TreeNode<Int>)
    }
    var level = 0
    while levelOrderQueue.count() != 0 {
        let countOfEachLevel = levelOrderQueue.count()
        var levelCounts: Int = 0
        for _ in 0..<countOfEachLevel {
            let currentNode = levelOrderQueue.pop()
            levelCounts += currentNode?.data ?? 0
            if let leftNode = currentNode?.leftNode {
                levelOrderQueue.push(ele: leftNode)
            }
            if let rightNode = currentNode?.rightNode {
                levelOrderQueue.push(ele: rightNode)
            }
        }
        print("LEVEL: \(level) \(levelCounts) \(countOfEachLevel)")
        result.append(Double(levelCounts)/Double(countOfEachLevel))
        level += 1
    }
    return result
}

func levelOrderSuccessor<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, data: Int) -> Int {
    guard let _ = node else { return -1 }
    if let data = node?.data {
        levelOrderQueue.push(ele: node as! TreeNode<Int>)
    }
    var gotData: Bool = false
    while levelOrderQueue.count() != 0 {
        let countOfEachLevel = levelOrderQueue.count()
        for _ in 0..<countOfEachLevel {
            let currentNode = levelOrderQueue.pop()
            if let leftNode = currentNode?.leftNode {
                levelOrderQueue.push(ele: leftNode)
            }
            if let rightNode = currentNode?.rightNode {
                levelOrderQueue.push(ele: rightNode)
            }
            if currentNode?.data ?? 0 == data {
                gotData = true
                break
            }
        }
        if gotData {
            break
        }
    }
    return levelOrderQueue.pop()?.data ?? -1
}


var leftViewDict = [Int: Int]()
func leftView<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, level: Int) {
    guard let _ = node else { return }
    if let _ = leftViewDict[level] {
        
    } else {
        if let data = node?.data {
            print("\(data)", terminator: " ")
            leftViewDict[level] = (data as! Int)
        }
    }
    leftView(node?.leftNode, level: level + 1)
    leftView(node?.rightNode, level: level + 1)
}

var rightViewDict = [Int: Int]()
func rightView<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, level: Int) {
    guard let _ = node else { return }
    if let _ = rightViewDict[level] {
        
    } else {
        if let data = node?.data {
            print("\(data)", terminator: " ")
            rightViewDict[level] = (data as! Int)
        }
    }
    rightView(node?.rightNode, level: level + 1)
    rightView(node?.leftNode, level: level + 1)
}

func isSibling<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, x: Int, y: Int) -> Bool {
    guard let node = node as? TreeNode<Int>, (node.data != x || node.data != y) else { return false }
    if node.rightNode != nil && node.leftNode != nil {
        return (node.rightNode?.data == x && node.leftNode?.data == y) || (node.leftNode?.data == x && node.rightNode?.data == y) || (isSibling(node.leftNode, x: x, y: y)) || (isSibling(node.rightNode, x: x, y: y))
    }
    return false
}

func isSymmetricQueueBased<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) -> Bool {
    if node == nil { return true }
    
    if node?.rightNode == nil && node?.leftNode == nil { return true }
    if node?.rightNode == nil || node?.leftNode == nil { return false }
    
    var symmetricQueue = Queue<TreeNode<T>>()
    if let left = node?.leftNode {
        symmetricQueue.push(ele: left)
    }
    if let right = node?.rightNode {
        symmetricQueue.push(ele: right)
    }

    while symmetricQueue.count() > 0 {
        let node1 = symmetricQueue.pop()
        let node2 = symmetricQueue.pop()
        if node1?.data != node2?.data {
            print("DTA:: \(node1?.data)")
            print("DTA:: \(node2?.data)")
            return false
        }
        let node1Left = node1?.leftNode
        let node1Right = node1?.rightNode

        let node2Left = node2?.leftNode
        let node2Right = node2?.rightNode

        if node1Left == nil && node2Right == nil {
            //do nothing
        } else if node1Left == nil || node2Right == nil {
            return false
        } else if let node1Left = node1Left, let node2Right = node2Right {
            symmetricQueue.push(ele: node1Left)
            symmetricQueue.push(ele: node2Right)
        }
        if node2Left == nil && node1Right == nil {
            //do nothing
        } else if node2Left == nil || node1Right == nil {
            return false
        } else if let node2Left = node2Left, let node1Right = node1Right {
            symmetricQueue.push(ele: node2Left)
            symmetricQueue.push(ele: node1Right)
        }
    }
    return true
}

func isCousin<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, x: Int, y: Int) -> Bool {
    guard let node = node as? TreeNode<Int> else { return false }
    let levelOfX = getLevel(node, number: x, level: 0)
    let levelOfY = getLevel(node, number: y, level: 0)
    print("LEVELX : \(x) \(y) -- \(levelOfX) \(levelOfY) \(!(isSibling(node, x: x, y: y)))")
    return (levelOfX == levelOfY) && !(isSibling(node, x: x, y: y))
}

func getLevel<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) -> Int {
    if node == nil {
        return 0
    }
    if node?.leftNode == nil && node?.rightNode == nil {
        return 1
    }
    return max(getLevel(node?.leftNode), getLevel(node?.rightNode)) + 1
}

func isSumTree<T: Comparable & CustomStringConvertible & AdditiveArithmetic>(_ node: TreeNode<T>?) -> Bool {
    guard let _ = node else { return true }
    let rightNode = node?.rightNode
    let leftNode = node?.leftNode
    if rightNode != nil && leftNode != nil {
        if (node?.data as! Int) == (rightNode?.data as! Int) + (leftNode?.data as! Int) {
            return isSumTree(rightNode) && isSumTree(leftNode)
        } else {
            return false
        }
    } else if rightNode != nil {
        if (node?.data as! Int) == (rightNode?.data as! Int) {
            return isSumTree(rightNode)
        } else {
            return false
        }
    } else if leftNode != nil {
        if (node?.data as! Int) == (leftNode?.data as! Int) {
            return isSumTree(leftNode)
        } else {
            return false
        }
    }
    return true
}

func printLeaves<T: Comparable & CustomStringConvertible & AdditiveArithmetic>(_ node: TreeNode<T>?) {
    guard let _ = node else { return }
    if node?.rightNode == nil && node?.leftNode == nil {
        if let data = node?.data {
            print("\(data)", terminator: " ")
        }
    }
    printLeaves(node?.leftNode)
    printLeaves(node?.rightNode)
}

func search<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, searchElement: T?) {
    guard let _ = node else { return }
    if let data = node?.data, data == searchElement {
        print("ELEMENT FOUND \(data)")
        return
    }
    search(node?.leftNode, searchElement: searchElement)
    search(node?.rightNode, searchElement: searchElement)
}

func getLevel<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, number: Int, level: Int) -> Int {
    guard let node = node else { return 0 }
    if node.data as? Int ?? 0 == number {
        return level
    }
    if node.leftNode != nil {
        let level = getLevel(node.leftNode, number: number, level: level + 1)
        if level != 0 {
            return level
        }
    }
    if node.rightNode != nil {
        return getLevel(node.rightNode, number: number, level: level + 1)
    }
    return 0
}

func invertBT<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) -> TreeNode<T>? {
    if node == nil {
         return nil
    }
    let left = invertBT(node?.leftNode)
    let right = invertBT(node?.rightNode)

    node?.leftNode = right
    node?.rightNode = left
    
    return node
}

func LCAOfBinaryTree<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, x: Int, y : Int, xFound: Bool = false, yFound: Bool = false) -> Int? {
    if node == nil {
        return nil
    }
    
    let xFound = xFound ? xFound : node?.data as? Int == x
    let yFound = yFound ? yFound : node?.data as? Int == y

    if node?.leftNode != nil {
        let leftFound = LCAOfBinaryTree(node?.leftNode, x: x, y: y, xFound: xFound, yFound: yFound)
        if leftFound != nil {
            return leftFound
        }
    }
    if node?.rightNode != nil {
        let rightFound = LCAOfBinaryTree(node?.rightNode, x: x, y: y, xFound: xFound, yFound: yFound)
        if rightFound != nil {
            return rightFound
        }
    }

    if xFound && yFound {
        return node?.data as? Int
    } else if xFound && y == node?.data as? Int {
        return node?.data as? Int
    } else if yFound && x == node?.data as? Int {
        return node?.data as? Int
    } else {
        return nil
    }
}

//MARK: Tree Making
let root = TreeNode<Int>(data: 1)
root.leftNode = TreeNode<Int>(data: 2)
root.rightNode = TreeNode<Int>(data: 3)
root.leftNode?.leftNode = TreeNode<Int>(data: 4)
root.leftNode?.rightNode = TreeNode<Int>(data: 5)
root.rightNode?.leftNode = TreeNode<Int>(data: 6)
root.rightNode?.rightNode = TreeNode<Int>(data: 7)
root.rightNode?.rightNode?.leftNode = TreeNode<Int>(data: 8)

LCAOfBinaryTree(root, x: 4, y: 5)
//MARK: Binary Tree Queries
print("############################")
print("INORDER ::::")
inorder(root)
print("\n############################")

print("PREORDER ::::")
preorder(root)
print("\n############################")

print("POSTORDER ::::")
postorder(root)
print("\n############################")

print("SEARCH ::::")
search(root, searchElement: 5)
print("############################")

print("LEVEL ORDER ::::")
levelOrder(root)
print("\n############################")

print("LEFT VIEW ::::")
leftView(root, level: 0)
print("\n############################")

print("RIGHT VIEW ::::")
rightView(root, level: 0)
print("\n############################")

print("RIGHT VIEW ::::")
print(isSumTree(root))

//MARK: Sum Tree Making
let symmetricRoot1 = TreeNode<Int>(data: 6)
symmetricRoot1.leftNode = TreeNode<Int>(data: 4)
symmetricRoot1.rightNode = TreeNode<Int>(data: 4)
symmetricRoot1.leftNode?.leftNode = TreeNode<Int>(data: 1)
symmetricRoot1.leftNode?.rightNode = TreeNode<Int>(data: 3)
symmetricRoot1.leftNode?.rightNode?.rightNode = TreeNode<Int>(data: 8)
symmetricRoot1.rightNode?.leftNode = TreeNode<Int>(data: 3)
symmetricRoot1.rightNode?.rightNode = TreeNode<Int>(data: 1)
symmetricRoot1.rightNode?.leftNode?.leftNode = TreeNode<Int>(data: 8)

print("IS SYMMETRIC Queue based::::")
print(isSymmetricQueueBased(root))
print(isSymmetricQueueBased(symmetricRoot1))

//MARK: Sum Tree Making
let root1 = TreeNode<Int>(data: 6)
root1.leftNode = TreeNode<Int>(data: 4)
root1.rightNode = TreeNode<Int>(data: 2)
root1.leftNode?.leftNode = TreeNode<Int>(data: 1)
root1.leftNode?.rightNode = TreeNode<Int>(data: 3)
root1.rightNode?.leftNode = TreeNode<Int>(data: 1)
root1.rightNode?.rightNode = TreeNode<Int>(data: 1)
print(isSumTree(root1))
print("############################")

print("LEAVES ::::")
printLeaves(root)
print("\n############################")

print("############################")
print("Avg of Each Level: ::::")

print(averageOfEachlevel(root))

print("############################")
print("LEVEL ORDFER SUCCESSOR ::::")
print("LEVEL ORDFER SUCCESSOR OF 5 : \(levelOrderSuccessor(root, data: 5))")
print("LEVEL ORDFER SUCCESSOR OF 3 : \(levelOrderSuccessor(root, data: 3))")
print("LEVEL ORDFER SUCCESSOR OF 7 : \(levelOrderSuccessor(root, data: 7))")

print("############################")
print("SIBLING ::::")
print("isSIBLING 4 & 5 : \(isSibling(root, x: 4, y: 5))")
print("isSIBLING 4 & 6 : \(isSibling(root, x: 4, y: 6))")

print("isSIBLING 4 & 5 : \(isSibling(root, x: 5, y: 4))")
print("isSIBLING 4 & 6 : \(isSibling(root, x: 6, y: 4))")

print("############################")
print("COUSINS ::::")
print("isCOUSINS 4 & 5 : \(isCousin(root, x: 4, y: 5))")
print("isCOUSINS 4 & 6 : \(isCousin(root, x: 4, y: 6))")

print("############################")
print("LEVEL ::::")
print("LEVEL OF 4 : \(getLevel(root, number: 4, level: 0))")
print("LEVEL OF 2 : \(getLevel(root, number: 2, level: 0))")
print("LEVEL OF 1: \(getLevel(root, number: 5, level: 0))")

let root2 = TreeNode<Int>(data: 1)
root2.leftNode = TreeNode<Int>(data: 2)
root2.rightNode = TreeNode<Int>(data: 2)
root2.leftNode?.leftNode = TreeNode<Int>(data: 3)
root2.leftNode?.rightNode = TreeNode<Int>(data: 5)
root2.leftNode?.rightNode?.leftNode = TreeNode<Int>(data: 6)
root2.rightNode?.leftNode = TreeNode<Int>(data: 5)
root2.rightNode?.rightNode = TreeNode<Int>(data: 3)
root2.rightNode?.leftNode?.rightNode = TreeNode<Int>(data: 6)

func isSymmetric<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, left: TreeNode<T>?, right: TreeNode<T>?) -> Bool {
    if left == nil && right == nil {
        return true
    } else if left == nil || right == nil {
        return false
    } else {
        return (left?.data == right?.data) && isSymmetric(node, left: left?.rightNode, right: right?.leftNode) && isSymmetric(node, left: left?.leftNode, right: right?.rightNode)
    }
}

print("############################")
print("IS SYmmetric ::::")

print(isSymmetric(root2, left: root2.leftNode, right: root2.rightNode))

let root3 = TreeNode<Int>(data: 1)
root3.leftNode = TreeNode<Int>(data: 2)
root3.rightNode = TreeNode<Int>(data: 2)
root3.leftNode?.leftNode = TreeNode<Int>(data: 3)
root3.leftNode?.leftNode?.leftNode = TreeNode<Int>(data: 3)
root3.leftNode?.leftNode?.leftNode?.leftNode = TreeNode<Int>(data: 3)
root3.leftNode?.leftNode?.leftNode?.leftNode?.rightNode = TreeNode<Int>(data: 3)
root3.leftNode?.leftNode?.leftNode?.leftNode?.rightNode?.leftNode = TreeNode<Int>(data: 3)

root3.leftNode?.rightNode = TreeNode<Int>(data: 5)
root3.leftNode?.rightNode?.leftNode = TreeNode<Int>(data: 6)
root3.leftNode?.rightNode?.leftNode?.leftNode = TreeNode<Int>(data: 6)
root3.leftNode?.rightNode?.leftNode?.rightNode = TreeNode<Int>(data: 6)
root3.leftNode?.rightNode?.leftNode?.rightNode?.leftNode = TreeNode<Int>(data: 6)

root3.rightNode?.leftNode = TreeNode<Int>(data: 5)
root3.rightNode?.rightNode = TreeNode<Int>(data: 3)
root3.rightNode?.leftNode?.rightNode = TreeNode<Int>(data: 6)

var diameter: Int = 0
func diameterOfBinaryTree<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) -> Int {
    if node?.leftNode == nil && node?.rightNode == nil {
        return 0
    }
    var leftDiameter: Int = 0
    var rightDiameter: Int = 0
    if node?.leftNode != nil {
        leftDiameter = diameterOfBinaryTree(node?.leftNode) + 1
    }
    if node?.rightNode != nil {
        rightDiameter = diameterOfBinaryTree(node?.rightNode) + 1
    }
    if leftDiameter+rightDiameter > diameter {
        diameter = leftDiameter+rightDiameter
    }
    return leftDiameter > rightDiameter ? leftDiameter : rightDiameter
}

print("############################")
print("DiAMETER ::::")

diameterOfBinaryTree(root2)
print("DIAMETER : \(diameter)")

diameter = 0
diameterOfBinaryTree(root3)
print("DIAMETER : \(diameter)")

print("############################")
print("INVERT TREE ::::")

levelOrder(root)
let root5 = invertBT(root)
levelOrder(root5)

func flattenBinaryTree<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?) -> TreeNode<T>? {
    if node == nil  {
        return nil
    }
    var currentNode = node
    while currentNode?.leftNode != nil || currentNode?.rightNode != nil {
        if currentNode?.leftNode != nil {
            let currentNodeRight = currentNode?.rightNode
            var currentLeftNode = currentNode?.leftNode
            currentNode?.rightNode = currentLeftNode
            currentNode?.leftNode = nil
            while currentLeftNode?.rightNode != nil {
                currentLeftNode = currentLeftNode?.rightNode
            }
            currentLeftNode?.rightNode = currentNodeRight
        }
        currentNode = currentNode?.rightNode
    }
    return node
}

print("############################")
print("FLATTEN Tree ::::")
levelOrder(root)
let root6 = invertBT(root)
let root7 = flattenBinaryTree(root6)
levelOrder(root7)

//MARK: VERTICAL ORDER Traversal
var verticalOrderTraversalDict = [Int: [Int]]()
var maxLeft = 0
var maxRight = 0
func verticalOrderTraversal<T: Comparable & CustomStringConvertible>(_ node: TreeNode<T>?, level: Int = 0) {
    if verticalOrderTraversalDict[level] == nil {
        verticalOrderTraversalDict[level] = [(node?.data as? Int) ?? 0]
    } else {
        var arr = verticalOrderTraversalDict[level]
        arr?.append((node?.data as? Int) ?? 0)
        verticalOrderTraversalDict[level] = arr
    }
    if node?.leftNode != nil {
        verticalOrderTraversal(node?.leftNode, level: level - 1)
        if level - 1 < maxLeft {
            maxLeft = level - 1
        }
    }
    if node?.rightNode != nil {
        verticalOrderTraversal(node?.rightNode, level: level + 1)
        if level + 1 > maxRight {
            maxRight = level + 1
        }
    }
}

//MARK: Sum Tree Making
let verticalOrderRoot1 = TreeNode<Int>(data: 6)
verticalOrderRoot1.leftNode = TreeNode<Int>(data: 4)
verticalOrderRoot1.rightNode = TreeNode<Int>(data: 4)
verticalOrderRoot1.leftNode?.leftNode = TreeNode<Int>(data: 1)
verticalOrderRoot1.leftNode?.rightNode = TreeNode<Int>(data: 3)
verticalOrderRoot1.leftNode?.rightNode?.rightNode = TreeNode<Int>(data: 8)
verticalOrderRoot1.rightNode?.leftNode = TreeNode<Int>(data: 3)
verticalOrderRoot1.rightNode?.rightNode = TreeNode<Int>(data: 1)
verticalOrderRoot1.rightNode?.leftNode?.leftNode = TreeNode<Int>(data: 8)

verticalOrderTraversal(verticalOrderRoot1)
print("\n")
print("############################")
print("Vertical Order Traversal ::::")
for i in maxLeft...maxRight {
    print(verticalOrderTraversalDict[i])
}

//MARK: Tree from Inorder and Preorder

func treeFromInorderPostOrder(currentNode: TreeNode<Int>? = nil, inorder: [Int], preorder: [Int]) {
    var leftInorder: [Int] = [Int]()
    var rightInorder: [Int] = [Int]()

    var isLeftDone: Bool = false
    
    for i in inorder {
        print("KKIKI : \(i)")
        if i == preorder[0] {
            isLeftDone = true
        } else if !isLeftDone {
            leftInorder.append(i)
        } else {
            rightInorder.append(i)
        }
    }
    let leftTreeCount = leftInorder.count
    if leftTreeCount > 0 {
        currentNode?.leftNode = TreeNode<Int>(data: preorder[1])
        treeFromInorderPostOrder(currentNode: currentNode?.leftNode, inorder: leftInorder, preorder: Array(preorder[1...leftTreeCount]))
    }
    let rightTreeCount = rightInorder.count
    if rightTreeCount > 0 {
        currentNode?.rightNode = TreeNode<Int>(data: preorder[1+leftTreeCount])
        treeFromInorderPostOrder(currentNode: currentNode?.rightNode, inorder: rightInorder, preorder: Array(preorder[(1+leftTreeCount)..<preorder.count]))
    }
}

//Inorder sequence: D B E A F C
//Preorder sequence: A B D E C F
let inorder = [4, 2, 5, 1, 6, 3]
let preOrder = [1, 2, 4, 5, 3, 6]

let treeFromInorderPostOrderRoot = TreeNode<Int>(data: preOrder[0])

print("############################")
print("Tree From Inorder PostOrder ::::")
treeFromInorderPostOrder(currentNode: treeFromInorderPostOrderRoot, inorder: inorder, preorder: preOrder)
print("\nInorder ::::")
inorder(treeFromInorderPostOrderRoot)
print("\nPreorder ::::")
preorder(treeFromInorderPostOrderRoot)
print("\nPostorder ::::")
postorder(treeFromInorderPostOrderRoot)

//MARK: Path sum equal to a number

func hasPathSum(currentNode: TreeNode<Int>? = nil, sum: Int) -> Bool {
    if currentNode == nil {
        return false
    }
    if currentNode?.leftNode == nil && currentNode?.rightNode == nil {
        if currentNode?.data ?? 0 == sum {
            return true
        }
        return false
    }
    return hasPathSum(currentNode: currentNode?.leftNode, sum: sum - (currentNode?.data ?? 0)) || hasPathSum(currentNode: currentNode?.rightNode, sum: sum - (currentNode?.data ?? 0))
}

//MARK: Sum Tree Making
let hasPathSumRoot1 = TreeNode<Int>(data: 6)
hasPathSumRoot1.leftNode = TreeNode<Int>(data: 4)
hasPathSumRoot1.rightNode = TreeNode<Int>(data: 4)
hasPathSumRoot1.leftNode?.leftNode = TreeNode<Int>(data: 1)
hasPathSumRoot1.leftNode?.rightNode = TreeNode<Int>(data: 3)
hasPathSumRoot1.leftNode?.rightNode?.rightNode = TreeNode<Int>(data: 8)
hasPathSumRoot1.rightNode?.leftNode = TreeNode<Int>(data: 3)
hasPathSumRoot1.rightNode?.rightNode = TreeNode<Int>(data: 1)
hasPathSumRoot1.rightNode?.leftNode?.leftNode = TreeNode<Int>(data: 9)


print(hasPathSum(currentNode: hasPathSumRoot1, sum: 22))

//MARK: Sum root to leaf numbers
func getSumRootToLeaf(currentNode: TreeNode<Int>? = nil, sum: Int) -> Int {
    if currentNode == nil {
        return 0
    }
    let currentNodeData = currentNode?.data ?? 0
    var suma = sum * 10 + currentNodeData
    if currentNode?.leftNode == nil && currentNode?.rightNode == nil {
        return suma
    }
    return getSumRootToLeaf(currentNode: currentNode?.leftNode, sum: suma) + getSumRootToLeaf(currentNode: currentNode?.rightNode, sum: suma)
}

//MARK: Sum Tree Making
let sumRootToLeaf1 = TreeNode<Int>(data: 6)
sumRootToLeaf1.leftNode = TreeNode<Int>(data: 4)
sumRootToLeaf1.rightNode = TreeNode<Int>(data: 4)
sumRootToLeaf1.leftNode?.leftNode = TreeNode<Int>(data: 1)

getSumRootToLeaf(currentNode: sumRootToLeaf1, sum: 0)

//MARK: Max Path sum
var maxSum = 0
func getMaxPathSum(currentNode: TreeNode<Int>? = nil) -> Int {
    if currentNode == nil {
        return 0
    }
    let currentNodeData = currentNode?.data ?? 0
    if currentNode?.leftNode == nil && currentNode?.rightNode == nil {
        return currentNodeData
    }
    let leftPathSum = getMaxPathSum(currentNode: currentNode?.leftNode)
    let rightPathSum = getMaxPathSum(currentNode: currentNode?.rightNode)
    let tempSum = leftPathSum + rightPathSum + currentNodeData
    if tempSum > maxSum {
        maxSum = tempSum
    }
    return max(leftPathSum + currentNodeData, rightPathSum + currentNodeData)
}

//MARK: Path Exists or not from root to leaf

func pathExists(currentNode: TreeNode<Int>?, path: [Int]) -> Bool {
    if currentNode == nil {
        return path.count == 0
    }
    if currentNode?.data ?? 0 != path.first {
        return false
    }
    return pathExists(currentNode: currentNode?.leftNode, path: Array(path.dropFirst())) || pathExists(currentNode: currentNode?.rightNode, path: Array(path.dropFirst()))
}

//MARK: Sum Tree Making
let maxPathSumLeaf1 = TreeNode<Int>(data: -10)
maxPathSumLeaf1.leftNode = TreeNode<Int>(data: 9)
maxPathSumLeaf1.rightNode = TreeNode<Int>(data: 20)
maxPathSumLeaf1.rightNode?.leftNode = TreeNode<Int>(data: 15)
maxPathSumLeaf1.rightNode?.rightNode = TreeNode<Int>(data: 7)

getMaxPathSum(currentNode: maxPathSumLeaf1)
print(maxSum)

pathExists(currentNode: maxPathSumLeaf1, path: [-10, 20, 15])
pathExists(currentNode: maxPathSumLeaf1, path: [-10, 9])
pathExists(currentNode: maxPathSumLeaf1, path: [-10, 8])


//MARK: Children Sum Property

func childrenSumProperty(currentNode: TreeNode<Int>?) {
    if currentNode == nil { return }

    if (currentNode?.data ?? 0) > ((currentNode?.rightNode?.data ?? 0) + (currentNode?.leftNode?.data ?? 0)) {
        if currentNode?.leftNode != nil {
            currentNode?.leftNode?.data = (currentNode?.data ?? 0) - (currentNode?.rightNode?.data ?? 0)
        } else if currentNode?.rightNode != nil {
            currentNode?.rightNode?.data = (currentNode?.data ?? 0) - (currentNode?.leftNode?.data ?? 0)
        }
    }
    
    if currentNode?.leftNode != nil {
        childrenSumProperty(currentNode: currentNode?.leftNode)
    }
    
    if currentNode?.rightNode != nil {
        childrenSumProperty(currentNode: currentNode?.rightNode)
    }
    
    if currentNode?.leftNode != nil || currentNode?.rightNode != nil {
        currentNode?.data = (currentNode?.leftNode?.data ?? 0) + (currentNode?.rightNode?.data ?? 0)
    }
}

let childrenSumProp1 = TreeNode<Int>(data: 110)
childrenSumProp1.leftNode = TreeNode<Int>(data: 9)
childrenSumProp1.rightNode = TreeNode<Int>(data: 20)
childrenSumProp1.rightNode?.leftNode = TreeNode<Int>(data: 15)
childrenSumProp1.rightNode?.rightNode = TreeNode<Int>(data: 7)
childrenSumProp1.leftNode?.leftNode = TreeNode<Int>(data: 5)
childrenSumProp1.leftNode?.rightNode = TreeNode<Int>(data: 7)

childrenSumProperty(currentNode: childrenSumProp1)
print(levelOrder(childrenSumProp1))


func lca(currentNode: TreeNode<Int>?, element1: Int, element2: Int) -> Int? {
    if currentNode == nil { return nil }
    
    if currentNode?.data == element1 || currentNode?.data == element2 {
        return currentNode?.data
    }
    let lcaLeft = lca(currentNode: currentNode?.leftNode, element1: element1, element2: element2)
    let lcaRight = lca(currentNode: currentNode?.rightNode, element1: element1, element2: element2)
    
    if lcaLeft != nil && lcaRight != nil {
        return currentNode?.data
    } else {
        return lcaLeft ?? lcaRight ?? nil
    }
}

let lcaProp1 = TreeNode<Int>(data: 110)
lcaProp1.leftNode = TreeNode<Int>(data: 9)
lcaProp1.rightNode = TreeNode<Int>(data: 20)
lcaProp1.rightNode?.leftNode = TreeNode<Int>(data: 15)
lcaProp1.rightNode?.rightNode = TreeNode<Int>(data: 7)
lcaProp1.leftNode?.leftNode = TreeNode<Int>(data: 5)
lcaProp1.leftNode?.rightNode = TreeNode<Int>(data: 19)

print("LCA : \(lca(currentNode: lcaProp1, element1: 5, element2: 19) ?? 0)")


import CommonCrypto
import CryptoKit

func md5Hash(_ input: String) -> String {
    let length = Int(CC_MD5_DIGEST_LENGTH)
    let messageData = input.data(using: .utf8)!
    var digestData = Data(count: length)

    _ = digestData.withUnsafeMutableBytes { digestBytes in
        messageData.withUnsafeBytes { messageBytes in
            CC_MD5(messageBytes.baseAddress, CC_LONG(messageData.count), digestBytes.bindMemory(to: UInt8.self).baseAddress)
        }
    }

    return digestData.map { String(format: "%02hhx", $0) }.joined()
}

let url = "https://example.com/image.jpg"
let cacheKey = md5Hash(url)
print(cacheKey)

func sha256Hash(_ input: String) -> String {
    let inputData = Data(input.utf8)
    let hashed = SHA256.hash(data: inputData)
    return hashed.map { String(format: "%02x", $0) }.joined()
}

let url1 = "https://example.com/image.jpg"
let cacheKey1 = sha256Hash(url1)
print(cacheKey1)


extension String {
    subscript(_ index: Int) -> String? {
        guard index < count else {
            return nil
        }
        return String(self[self.index(startIndex, offsetBy: index)])
    }
}


//func btFromString(root: TreeNode<String>, givenString: String) {
//    
//    let getStrings = getStrings(givenString: givenString)
//    if givenString != "" {
//        root.data = getStrings.first ?? ""
//    }
//    
//}
//
//func getStrings(givenString: String) -> [String] {
//
//    guard !givenString.isEmpty else {
//        return []
//    }
//
//    
//    var nodeData: String = ""
//    
//    
//    var index = 0
//
//    for i in givenString {
//        if String(i) == "(" {
//            index += 1
//            break
//        } else {
//            nodeData.append(String(i))
//            index += 1
//        }
//    }
//    
//    var leftData = ""
//    
//    while givenString[index] != ")" {
//        leftData.append(givenString[index] ?? "")
//        index += 1
//    }
//    
//    index += 2
//    
//    while index < givenString.count {
//        
//    }
//    
//    return []
//}
