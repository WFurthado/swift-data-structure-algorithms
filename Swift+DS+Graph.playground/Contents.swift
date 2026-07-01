import UIKit

// https://www.kodeco.com/773-swift-algorithm-club-graphs-with-adjacency-list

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

var statcjfjigf = Stack<(Int, Int)>()

statcjfjigf.push(ele: (1, 2))


var dfufhiuhrg = Stack<(String, Int)>()

dfufhiuhrg.push(ele: ("A", 1))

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

//MARK: Vertex
struct Vertex<T: Hashable> {
    var data: T
}

extension Vertex: Hashable {
    func hash(into hasher: inout Hasher) {
        "\(data)".hashValue
    }

    static func ==(lhs: Vertex, rhs: Vertex) -> Bool { // 2
        return lhs.data == rhs.data
    }
}

extension Vertex: CustomStringConvertible {
    var description: String {
        return "\(data)"
    }
}


//MARK: EDGE

enum EdgeType {
    case directed, undirected
}

struct Edge<T: Hashable> {
    var source: Vertex<T>
    var destination: Vertex<T>
    let weight: Double?
}

extension Edge: Hashable {
    func hash(into hasher: inout Hasher) {
        "\(source)\(destination)\(String(weight ?? 0.0))".hashValue
    }
    
    static func ==(lhs: Edge<T>, rhs: Edge<T>) -> Bool {
        return lhs.source == rhs.source &&
        lhs.destination == rhs.destination &&
        lhs.weight == rhs.weight
    }
}

//MARK: Graph
protocol Graphable {
    associatedtype Element: Hashable // 1
    var description: CustomStringConvertible { get } // 2
    func createVertex(data: Element) -> Vertex<Element> // 3
    func add(_ type: EdgeType, from source: Vertex<Element>, to destination: Vertex<Element>, weight: Double?) // 4
    func weight(from source: Vertex<Element>, to destination: Vertex<Element>) -> Double? // 5
    func edges(from source: Vertex<Element>) -> [Edge<Element>]? // 6
}


//MARK: AdjacencyList
class AdjacencyList<T: Hashable> {
    var adjacencyDict : [Vertex<T>: [Edge<T>]] = [:]
    init() {}
}


extension AdjacencyList: Graphable {
    typealias Element = T
    
    func createVertex(data: Element) -> Vertex<Element> {
        let vertex = Vertex(data: data)
        
        if adjacencyDict[vertex] == nil {
            adjacencyDict[vertex] = []
        }
        
        return vertex
    }
    
    func addDirectedEdge(from source: Vertex<Element>, to destination: Vertex<Element>, weight: Double?) {
        let edge = Edge(source: source, destination: destination, weight: weight) // 1
        adjacencyDict[source]?.append(edge) // 2
    }
    
    func addUndirectedEdge(vertices: (Vertex<Element>, Vertex<Element>), weight: Double?) {
        let (source, destination) = vertices
        addDirectedEdge(from: source, to: destination, weight: weight)
        addDirectedEdge(from: destination, to: source, weight: weight)
    }
    
    func add(_ type: EdgeType, from source: Vertex<Element>, to destination: Vertex<Element>, weight: Double?) {
        switch type {
        case .directed:
            addDirectedEdge(from: source, to: destination, weight: weight)
        case .undirected:
            addUndirectedEdge(vertices: (source, destination), weight: weight)
        }
    }
    
    func weight(from source: Vertex<Element>, to destination: Vertex<Element>) -> Double? {
        guard let edges = adjacencyDict[source] else { // 1
            return nil
        }
        
        for edge in edges where edge.destination == destination { // 2
            return edge.weight
        }
        
        return nil // 4
    }
    
    func edges(from source: Vertex<Element>) -> [Edge<Element>]? {
        return adjacencyDict[source]
    }
    
    var description: CustomStringConvertible {
        var result = ""
        for (vertex, edges) in adjacencyDict {
            var edgeString = ""
            for (index, edge) in edges.enumerated() {
                if index != edges.count - 1 {
                    edgeString.append("\(edge.destination), ")
                } else {
                    edgeString.append("\(edge.destination)")
                }
            }
            result.append("\(vertex) ---> [ \(edgeString) ] \n ")
        }
        return result
    }

    func printBFS(from source: Vertex<Element>) -> [String] {
        var resultAray = [String]()

        var visitedVertexArr = [Vertex<Element>]()

        var queue = Queue<Vertex<Element>>()
        queue.push(ele: source)
                
        while queue.count() != 0 {
            if let currentVertex = queue.pop() {
                if !visitedVertexArr.contains(currentVertex) {
                    resultAray.append(currentVertex.description)
                    if let edges = edges(from: currentVertex) {
                        for edge in edges {
                            queue.push(ele: edge.destination)
                        }
                    }
                    visitedVertexArr.append(currentVertex)
                }
            }
        }
        
        return resultAray
    }

    func printDFS(from source: Vertex<Element>) {
        var resultAray = [String]()

        var visitedVertexArr = [Vertex<Element>]()
        
        func printInternalDFS(from source: Vertex<Element>) {
            print(source.description)
            visitedVertexArr.append(source)
            if let edges = edges(from: source) {
                for edge in edges {
                    if !visitedVertexArr.contains(edge.destination) {
                        printInternalDFS(from: edge.destination)
                    }
                }
            }
        }
        printInternalDFS(from: source)
    }

    func printAllPaths(from source: Vertex<Element>, dest: Vertex<Element>) {
        var resultAray = [String]()

        var visitedVertexArr = [Vertex<Element>]()
        
        func printInternalAllPaths(from currentNode: Vertex<Element>, path: [Vertex<Element>]) {
            visitedVertexArr.append(currentNode)
            if let edges = edges(from: currentNode) {
                for edge in edges {
                    if !visitedVertexArr.contains(edge.destination) && edge.destination != source && edge.destination != dest {
                        var intpath = path
                        intpath.append(edge.destination)
                        printInternalAllPaths(from: edge.destination, path: intpath)
                    } else if edge.destination == dest {
                        var path = path
                        path.append(edge.destination)
                        for pat in path {
                            print("\(pat.description) -> ", terminator: "")
                        }
                        print("END")
                    }
                }
            }
            visitedVertexArr.removeLast()
        }
        printInternalAllPaths(from: source, path: [source])
    }

    func printDetectCycle(from source: Vertex<Element>) {
        var visitedVertexArr = [Vertex<Element>]()
        
        func printAllCyclePaths(from currentNode: Vertex<Element>, path: [Vertex<Element>]) {
            visitedVertexArr.append(currentNode)
            if let edges = edges(from: currentNode) {
                for edge in edges {
                    if edge.destination == source {
                        var path = path
                        path.append(edge.destination)
                        for pat in path {
                            print("\(pat.description) -> ", terminator: "")
                        }
                    } else if !visitedVertexArr.contains(edge.destination) && edge.destination != source {
                        var intpath = path
                        intpath.append(edge.destination)
                        printAllCyclePaths(from: edge.destination, path: intpath)
                    }
                }
            }
            visitedVertexArr.removeLast()
        }
        printAllCyclePaths(from: source, path: [source])
    }

    func printTopologicalSort(allVertices: [Vertex<Element>]) {
        var resultAray = [String]()

        var visitedVertexArr = [Vertex<Element>]()
        var stack = Stack<Vertex<Element>>()
        
        func printInternalTopologicalSort(from source: Vertex<Element>) {
            visitedVertexArr.append(source)
            if let edges = edges(from: source) {
                for edge in edges {
                    if !visitedVertexArr.contains(edge.destination) {
                        printInternalTopologicalSort(from: edge.destination)
                    }
                }
            }
            stack.push(ele: source)
        }

        for currentVertex in allVertices {
            if !visitedVertexArr.contains(currentVertex) {
                printInternalTopologicalSort(from: currentVertex)
            }
        }
        
        while stack.count() != 0 {
            let vertex = stack.pop()
            print("\(vertex?.description ?? "")")
        }
    }

    func shortestPathDijkstraAlgorithm(allVertices: [Vertex<Element>]) {
        var resultAray = [String]()

        var visitedVertexArr = [Vertex<Element>]()
        
        var ansDict = [Vertex<Element>: Double]()
        ansDict[allVertices[0]] = 0
        
        func internalShortestPathDijkstraAlgorithm(from source: Vertex<Element>) {
            visitedVertexArr.append(source)
            let pathTillCurrentEdge = ansDict[source] ?? 0
            if let edges = edges(from: source) {
                for edge in edges {
                    let throughSourcePath = pathTillCurrentEdge + (edge.weight ?? 0)
                    if let ans = ansDict[edge.destination] {
                        ansDict[edge.destination] = ans > throughSourcePath ? throughSourcePath : ans
                    } else {
                        ansDict[edge.destination] = throughSourcePath
                    }
                }
                
                if let vertex = getMinUnvisitedNode() {
                    internalShortestPathDijkstraAlgorithm(from: vertex)
                }
            }
        }

        func getMinUnvisitedNode() -> Vertex<Element>? {
            var min = Double.infinity
            var vertex: Vertex<Element>?
            
            for i in ansDict.keys {
                if !visitedVertexArr.contains(i), (ansDict[i] ?? 0) < min  {
                    min = ansDict[i] ?? 0
                    vertex = i
                }
            }
            return vertex
        }

        internalShortestPathDijkstraAlgorithm(from: allVertices[0])

        for i in ansDict {
            print("DIJ : \(i.key.description) \(i.value)")
        }
    }

    func shortestPathBellmanAlgorithm(allVertices: [Vertex<Element>]) {
        var resultAray = [String]()

        var visitedVertexArr = [Vertex<Element>]()
        
        var ansDict = [Vertex<Element>: Double]()
        ansDict[allVertices[0]] = 0
        
        var dataChanged: Bool = false
        
        func internalShortestPathBellmanAlgorithm(from source: Vertex<Element>) {
            visitedVertexArr.append(source)
            let pathTillCurrentEdge = ansDict[source] ?? 0
            if let edges = edges(from: source) {
                for edge in edges {
                    let throughSourcePath = pathTillCurrentEdge + (edge.weight ?? 0)
                    if let ans = ansDict[edge.destination] {
                        if ans > throughSourcePath {
                            ansDict[edge.destination] = throughSourcePath
                            dataChanged = true
                        }
                    } else {
                        ansDict[edge.destination] = throughSourcePath
                        dataChanged = true
                    }
                }
            }
        }

        for i in 0 ..< (allVertices.count - 1) {
            for vertex in allVertices {
                internalShortestPathBellmanAlgorithm(from: vertex)
            }
            if !dataChanged {
                // if no data change - then break
                break
            } else {
                dataChanged = false
            }
        }

        for i in ansDict {
            print("BELLMAN : \(i.key.description) \(i.value)")
        }
    }

    func shortestAllPathFloydWarshallAlgorithm(allVertices: [Vertex<Element>]) {
        
        var twoDarrWightArr = getAdjacentVertexPriceMatrix(allVertices: allVertices)
        
        func internalShortestAllPathFloydWarshallAlgorithm(from source: Vertex<Element>) {
            for vertexMain in allVertices where vertexMain != source {
                for vertexSub in allVertices where (vertexSub != source && vertexSub != vertexMain) {
                    let mainSourceIndex = (source.data as! Int) - 1
                    
                    let edgeSourceIndex = (vertexMain.data as! Int) - 1
                    let destIndex = (vertexSub.data as! Int) - 1
                    
                    let currentData = twoDarrWightArr[edgeSourceIndex][destIndex]
                    
                    if twoDarrWightArr[edgeSourceIndex][mainSourceIndex] != Double.infinity && twoDarrWightArr[mainSourceIndex][destIndex] != Double.infinity {
                        let throughData = twoDarrWightArr[edgeSourceIndex][mainSourceIndex] + twoDarrWightArr[mainSourceIndex][destIndex]
                        if throughData < currentData {
                            twoDarrWightArr[edgeSourceIndex][destIndex] = throughData
                        }
                    }
                }
            }
        }

        for vertex in allVertices {
            internalShortestAllPathFloydWarshallAlgorithm(from: vertex)
        }
        
        print(twoDarrWightArr)
    }

    func getAdjacentVertexPriceMatrix(allVertices: [Vertex<Element>]) -> [[Double]] {
        let verticesCount = allVertices.count
        
        var twoDarr = Array(repeating: Array(repeating: Double.infinity, count: verticesCount), count: verticesCount)

        for vertex in allVertices {
            twoDarr[(vertex.data as! Int) - 1][(vertex.data as! Int) - 1] = 0
            if let edges = edges(from: vertex) {
                for edge in edges {
                    twoDarr[(vertex.data as! Int) - 1][edge.destination.data as! Int - 1] = edge.weight ?? 0.0
                }
            }
        }
        
        return twoDarr
    }

    func findMSTPrimsAlgorithm(allVertices: [Vertex<Element>]) {
        var resultAray = [String]()

        var visitedVertexArr = [Vertex<Element>]()
        visitedVertexArr.append(allVertices[0])
                
        func internalFindMSTPrimsAlgorithm(from source: Vertex<Element>, destination: Vertex<Element>? = nil, minTillNow: Double = 0) {
            
            var minWeight = Double.infinity
            var isMinWeightSource: Bool = false
            var minWeightVertex: Vertex<Element> = source
            
            if let edges = edges(from: source) {
                for edge in edges where ((edge.weight ?? 0) < minWeight) {
                    if !visitedVertexArr.contains(edge.destination) {
                        minWeight = (edge.weight ?? 0)
                        minWeightVertex = edge.destination
                        isMinWeightSource = true
                    }
                }
            }

            if let dest = destination, let edges = edges(from: dest) {

                for edge in edges where ((edge.weight ?? 0) < minWeight) {
                    if !visitedVertexArr.contains(edge.destination) {
                        minWeight = (edge.weight ?? 0)
                        minWeightVertex = edge.destination
                        isMinWeightSource = false
                    }
                }
            }
            
            visitedVertexArr.append(minWeightVertex)

            if visitedVertexArr.count != allVertices.count {
                var source = source
                var dest = source
                
                if let destin = destination {
                    if isMinWeightSource {
                        source = minWeightVertex
                        dest = destin
                    } else {
                        source = destin
                        dest = minWeightVertex
                    }
                } else if destination == nil {
                    dest = minWeightVertex
                }
                print("MIN  - PRIM - \(minWeight)")
                internalFindMSTPrimsAlgorithm(from: source, destination: dest, minTillNow: minTillNow + minWeight)
            } else {
                print("MIN SPANNING TREE WEIGHT - PRIM - \(minTillNow + minWeight)")
                print("SPANNING TREE :: ")
                for i in visitedVertexArr {
                    print("\(i.description) -> ", terminator: "")
                }
                print(" EOT", terminator: "")
            }
        }
        
        internalFindMSTPrimsAlgorithm(from: allVertices[0])
    }

    func findAllHamiltanianCycle(allVertices: [Vertex<Element>]) {
        var hamiltonCycle: Int = 0
                
        func internalFindAllHamiltanianCycle(from source: Vertex<Element>, currentVertex: Vertex<Element>, visitedVertexArr: [Vertex<Element>]) {
            
            if source == currentVertex && visitedVertexArr.count > 0 {
                if visitedVertexArr.count == allVertices.count - 1 {
                    hamiltonCycle += 1
                    print("HamilTON \(hamiltonCycle) :: ", terminator: "")
                    for i in visitedVertexArr {
                        print("\(i.description) -> ", terminator: "")
                    }
                    print(" EOT")
                }
                return
            }

            if let edges = edges(from: currentVertex) {
                for edge in edges {
                    if !visitedVertexArr.contains(edge.destination) {
                        var intVisArray = visitedVertexArr
                        intVisArray.append(edge.destination)
                        internalFindAllHamiltanianCycle(from: source, currentVertex: edge.destination, visitedVertexArr: intVisArray)
                    }
                }
            }
        }
        
        internalFindAllHamiltanianCycle(from: allVertices[0], currentVertex: allVertices[0], visitedVertexArr: [])
    }
}


//MARK: Test Graph

let adjacencyList = AdjacencyList<String>()

let singapore = adjacencyList.createVertex(data: "Singapore")
let tokyo = adjacencyList.createVertex(data: "Tokyo")
let hongKong = adjacencyList.createVertex(data: "Hong Kong")
let detroit = adjacencyList.createVertex(data: "Detroit")
let sanFrancisco = adjacencyList.createVertex(data: "San Francisco")
let washingtonDC = adjacencyList.createVertex(data: "Washington DC")
let austinTexas = adjacencyList.createVertex(data: "Austin Texas")
let seattle = adjacencyList.createVertex(data: "Seattle")

adjacencyList.add(.undirected, from: singapore, to: hongKong, weight: 300)
adjacencyList.add(.undirected, from: singapore, to: tokyo, weight: 500)
adjacencyList.add(.undirected, from: hongKong, to: tokyo, weight: 250)
adjacencyList.add(.undirected, from: tokyo, to: detroit, weight: 450)
adjacencyList.add(.undirected, from: tokyo, to: washingtonDC, weight: 300)
adjacencyList.add(.undirected, from: hongKong, to: sanFrancisco, weight: 600)
adjacencyList.add(.undirected, from: detroit, to: austinTexas, weight: 50)
adjacencyList.add(.undirected, from: austinTexas, to: washingtonDC, weight: 292)
adjacencyList.add(.undirected, from: sanFrancisco, to: washingtonDC, weight: 337)
adjacencyList.add(.undirected, from: washingtonDC, to: seattle, weight: 277)
adjacencyList.add(.undirected, from: sanFrancisco, to: seattle, weight: 218)
adjacencyList.add(.undirected, from: austinTexas, to: sanFrancisco, weight: 297)

print(adjacencyList.description)


let adjacencyListNumbers = AdjacencyList<Int>()

let zero = adjacencyListNumbers.createVertex(data: 0)
let one = adjacencyListNumbers.createVertex(data: 1)
let two = adjacencyListNumbers.createVertex(data: 2)
let three = adjacencyListNumbers.createVertex(data: 3)
let four = adjacencyListNumbers.createVertex(data: 4)
let five = adjacencyListNumbers.createVertex(data: 5)
let six = adjacencyListNumbers.createVertex(data: 6)

adjacencyListNumbers.add(.undirected, from: zero, to: one, weight: 300)
adjacencyListNumbers.add(.undirected, from: zero, to: two, weight: 500)
adjacencyListNumbers.add(.undirected, from: one, to: three, weight: 250)
adjacencyListNumbers.add(.undirected, from: two, to: four, weight: 450)
adjacencyListNumbers.add(.undirected, from: three, to: four, weight: 300)
adjacencyListNumbers.add(.undirected, from: three, to: five, weight: 600)
adjacencyListNumbers.add(.undirected, from: four, to: five, weight: 50)
adjacencyListNumbers.add(.undirected, from: five, to: six, weight: 292)
//adjacencyListNumbers.add(.undirected, from: three, to: two, weight: 600)

print(adjacencyListNumbers.description)

print("BFS>>>>>>")
print(adjacencyListNumbers.printBFS(from: zero))
print("***************************")
print("DFS>>>>>>")
print(adjacencyListNumbers.printDFS(from: zero))
print("***************************")
print("All PAth from ZERO to FIVE>>>>>>")
print(adjacencyListNumbers.printAllPaths(from: zero, dest: five))


print("***************************")
print("ALL Cycle path directed Graph")

let adjacencyDirectedNumber = AdjacencyList<Int>()

let zeroDN = adjacencyDirectedNumber.createVertex(data: 0)
let oneDN = adjacencyDirectedNumber.createVertex(data: 1)
let twoDN = adjacencyDirectedNumber.createVertex(data: 2)
let threeDN = adjacencyDirectedNumber.createVertex(data: 3)
let fourDN = adjacencyDirectedNumber.createVertex(data: 4)
let fiveDN = adjacencyDirectedNumber.createVertex(data: 5)
let sixDN = adjacencyDirectedNumber.createVertex(data: 5)

adjacencyDirectedNumber.add(.directed, from: zeroDN, to: oneDN, weight: 300)
adjacencyDirectedNumber.add(.directed, from: oneDN, to: threeDN, weight: 250)
adjacencyDirectedNumber.add(.directed, from: threeDN, to: fourDN, weight: 300)
adjacencyDirectedNumber.add(.directed, from: threeDN, to: fiveDN, weight: 600)
adjacencyDirectedNumber.add(.directed, from: fiveDN, to: fourDN, weight: 50)
adjacencyDirectedNumber.add(.directed, from: fourDN, to: twoDN, weight: 450)
adjacencyDirectedNumber.add(.directed, from: twoDN, to: zeroDN, weight: 500)
adjacencyDirectedNumber.add(.directed, from: fiveDN, to: sixDN, weight: 292)
print(adjacencyDirectedNumber.printDetectCycle(from: zeroDN))


print("***************************")
print("Topological Sort:")

let adjacencyDirectedNumberTS = AdjacencyList<Int>()

let zeroTS = adjacencyDirectedNumberTS.createVertex(data: 0)
let oneTS = adjacencyDirectedNumberTS.createVertex(data: 1)
let twoTS = adjacencyDirectedNumberTS.createVertex(data: 2)
let threeTS = adjacencyDirectedNumberTS.createVertex(data: 3)
let fourTS = adjacencyDirectedNumberTS.createVertex(data: 4)
let fiveTS = adjacencyDirectedNumberTS.createVertex(data: 5)

adjacencyDirectedNumberTS.add(.directed, from: fiveTS, to: zeroTS, weight: 300)
adjacencyDirectedNumberTS.add(.directed, from: fiveTS, to: twoTS, weight: 250)
adjacencyDirectedNumberTS.add(.directed, from: fourTS, to: zeroTS, weight: 300)
adjacencyDirectedNumberTS.add(.directed, from: fourTS, to: oneTS, weight: 600)
adjacencyDirectedNumberTS.add(.directed, from: twoTS, to: threeTS, weight: 50)
adjacencyDirectedNumberTS.add(.directed, from: threeTS, to: oneTS, weight: 450)
print(adjacencyDirectedNumberTS.printTopologicalSort(allVertices: [zeroTS, oneTS, twoTS, threeTS, fourTS, fiveTS]))



print("***************************")
print("Dijkstra Alogotithm:")

let adjacencyDirectedNumberDS = AdjacencyList<Int>()

let oneDS = adjacencyDirectedNumberDS.createVertex(data: 1)
let twoDS = adjacencyDirectedNumberDS.createVertex(data: 2)
let threeDS = adjacencyDirectedNumberDS.createVertex(data: 3)
let fourDS = adjacencyDirectedNumberDS.createVertex(data: 4)
let fiveDS = adjacencyDirectedNumberDS.createVertex(data: 5)
let sixDS = adjacencyDirectedNumberDS.createVertex(data: 6)

adjacencyDirectedNumberDS.add(.directed, from: oneDS, to: twoDS, weight: 2)
adjacencyDirectedNumberDS.add(.directed, from: oneDS, to: threeDS, weight: 4)
adjacencyDirectedNumberDS.add(.directed, from: twoDS, to: threeDS, weight: 1)
adjacencyDirectedNumberDS.add(.directed, from: twoDS, to: fourDS, weight: 7)
adjacencyDirectedNumberDS.add(.directed, from: threeDS, to: fiveDS, weight: 3)
adjacencyDirectedNumberDS.add(.directed, from: fiveDS, to: fourDS, weight: 2)
adjacencyDirectedNumberDS.add(.directed, from: fiveDS, to: sixDS, weight: 5)
adjacencyDirectedNumberDS.add(.directed, from: fourDS, to: sixDS, weight: 1)

print(adjacencyDirectedNumberDS.shortestPathDijkstraAlgorithm(allVertices: [oneDS, twoDS, threeDS, fourDS, fiveDS, sixDS]))

print("***************************")
print("Bellman Alogotithm:")

let adjacencyDirectedNumberBM = AdjacencyList<Int>()

let oneBM = adjacencyDirectedNumberBM.createVertex(data: 1)
let twoBM = adjacencyDirectedNumberBM.createVertex(data: 2)
let threeBM = adjacencyDirectedNumberBM.createVertex(data: 3)
let fourBM = adjacencyDirectedNumberBM.createVertex(data: 4)
let fiveBM = adjacencyDirectedNumberBM.createVertex(data: 5)
let sixBM = adjacencyDirectedNumberBM.createVertex(data: 6)

adjacencyDirectedNumberBM.add(.directed, from: oneBM, to: twoBM, weight: 2)
adjacencyDirectedNumberBM.add(.directed, from: oneBM, to: threeBM, weight: 4)
adjacencyDirectedNumberBM.add(.directed, from: twoBM, to: threeBM, weight: 1)
adjacencyDirectedNumberBM.add(.directed, from: twoBM, to: fourBM, weight: 7)
adjacencyDirectedNumberBM.add(.directed, from: threeBM, to: fiveBM, weight: 3)
adjacencyDirectedNumberBM.add(.directed, from: fiveBM, to: fourBM, weight: 2)
adjacencyDirectedNumberBM.add(.directed, from: fiveBM, to: sixBM, weight: 5)
adjacencyDirectedNumberBM.add(.directed, from: fourBM, to: sixBM, weight: 1)

print(adjacencyDirectedNumberBM.shortestPathBellmanAlgorithm(allVertices: [oneBM, twoBM, threeBM, fourBM, fiveBM, sixBM]))

print(adjacencyDirectedNumberBM.getAdjacentVertexPriceMatrix(allVertices: [oneBM, twoBM, threeBM, fourBM, fiveBM, sixBM]))

print("***************************")
print("Floyd Warshall Alogotithm:")

let adjacencyDirectedNumberFW = AdjacencyList<Int>()

let oneFW = adjacencyDirectedNumberFW.createVertex(data: 1)
let twoFW = adjacencyDirectedNumberFW.createVertex(data: 2)
let threeFW = adjacencyDirectedNumberFW.createVertex(data: 3)
let fourFW = adjacencyDirectedNumberFW.createVertex(data: 4)
let fiveFW = adjacencyDirectedNumberFW.createVertex(data: 5)
let sixFW = adjacencyDirectedNumberFW.createVertex(data: 6)

adjacencyDirectedNumberFW.add(.directed, from: oneFW, to: twoFW, weight: 2)
adjacencyDirectedNumberFW.add(.directed, from: oneFW, to: threeFW, weight: 4)
adjacencyDirectedNumberFW.add(.directed, from: twoFW, to: threeFW, weight: 1)
adjacencyDirectedNumberFW.add(.directed, from: twoFW, to: fourFW, weight: 7)
adjacencyDirectedNumberFW.add(.directed, from: threeFW, to: fiveFW, weight: 3)
adjacencyDirectedNumberFW.add(.directed, from: fiveFW, to: fourFW, weight: 2)
adjacencyDirectedNumberFW.add(.directed, from: fiveFW, to: sixFW, weight: 5)
adjacencyDirectedNumberFW.add(.directed, from: fourFW, to: sixFW, weight: 1)


print(adjacencyDirectedNumberFW.shortestAllPathFloydWarshallAlgorithm(allVertices: [oneFW, twoFW, threeFW, fourFW, fiveFW, sixFW]))


print("***************************")
print("Prim's Alogotithm:")

let adjacencyDirectedNumberPA = AdjacencyList<Int>()

let onePA = adjacencyDirectedNumberPA.createVertex(data: 1)
let twoPA = adjacencyDirectedNumberPA.createVertex(data: 2)
let threePA = adjacencyDirectedNumberPA.createVertex(data: 3)
let fourPA = adjacencyDirectedNumberPA.createVertex(data: 4)
let fivePA = adjacencyDirectedNumberPA.createVertex(data: 5)
let sixPA = adjacencyDirectedNumberPA.createVertex(data: 6)
let sevenPA = adjacencyDirectedNumberPA.createVertex(data: 7)

adjacencyDirectedNumberPA.add(.undirected, from: onePA, to: twoPA, weight: 28)
adjacencyDirectedNumberPA.add(.undirected, from: onePA, to: sixPA, weight: 10)
adjacencyDirectedNumberPA.add(.undirected, from: twoPA, to: sevenPA, weight: 14)
adjacencyDirectedNumberPA.add(.undirected, from: twoPA, to: threePA, weight: 16)
adjacencyDirectedNumberPA.add(.undirected, from: sixPA, to: fivePA, weight: 25)
adjacencyDirectedNumberPA.add(.undirected, from: sevenPA, to: fivePA, weight: 24)
adjacencyDirectedNumberPA.add(.undirected, from: sevenPA, to: fourPA, weight: 18)
adjacencyDirectedNumberPA.add(.undirected, from: fivePA, to: fourPA, weight: 22)
adjacencyDirectedNumberPA.add(.undirected, from: threePA, to: fourPA, weight: 12)


print(adjacencyDirectedNumberPA.findMSTPrimsAlgorithm(allVertices: [onePA, twoPA, threePA, fourPA, fivePA, sixPA, sevenPA]))


print("***************************")
print("Hamiltanian Cycle:")

let adjacencyDirectedNumberHC = AdjacencyList<Int>()

let oneHC = adjacencyDirectedNumberHC.createVertex(data: 1)
let twoHC = adjacencyDirectedNumberHC.createVertex(data: 2)
let threeHC = adjacencyDirectedNumberHC.createVertex(data: 3)
let fourHC = adjacencyDirectedNumberHC.createVertex(data: 4)
let fiveHC = adjacencyDirectedNumberHC.createVertex(data: 5)
let sixHC = adjacencyDirectedNumberHC.createVertex(data: 6)
let sevenHC = adjacencyDirectedNumberHC.createVertex(data: 7)

adjacencyDirectedNumberHC.add(.undirected, from: oneHC, to: twoHC, weight: 28)
adjacencyDirectedNumberHC.add(.undirected, from: oneHC, to: sixHC, weight: 10)
adjacencyDirectedNumberHC.add(.undirected, from: twoHC, to: fiveHC, weight: 14)
adjacencyDirectedNumberHC.add(.undirected, from: twoHC, to: sixHC, weight: 16)
adjacencyDirectedNumberHC.add(.undirected, from: sixHC, to: fiveHC, weight: 25)
adjacencyDirectedNumberHC.add(.undirected, from: twoHC, to: threeHC, weight: 24)
adjacencyDirectedNumberHC.add(.undirected, from: fiveHC, to: fourHC, weight: 18)
adjacencyDirectedNumberHC.add(.undirected, from: threeHC, to: fourHC, weight: 22)
adjacencyDirectedNumberHC.add(.undirected, from: threeHC, to: oneHC, weight: 12)


print(adjacencyDirectedNumberHC.findAllHamiltanianCycle(allVertices: [oneHC, twoHC, threeHC, fourHC, fiveHC, sixHC, sevenHC]))




//MARK: Number of distinct islands

struct Pair: Hashable {
    let first: Int
    let second: Int
}

var setOfPairs: Set<[Pair]> = []

let arrayOfPairs = [Pair(first: 1, second: 2), Pair(first: 3, second: 4), Pair(first: 5, second: 6)]
let arrayOfPairs1 = [Pair(first: 1, second: 3), Pair(first: 3, second: 4), Pair(first: 5, second: 6)]
let arrayOfPairs2 = [Pair(first: 1, second: 2), Pair(first: 3, second: 4), Pair(first: 5, second: 6)]

setOfPairs.insert(arrayOfPairs)
setOfPairs.insert(arrayOfPairs1)
setOfPairs.insert(arrayOfPairs2)


// Printing the set to verify
print(setOfPairs.count)

//func numberOfDistinctIslands(arr: [[Int]]) -> Int {
//    
//    var intArr = arr
//    let arrRow = arr.count
//    let arrCol = arr.first?.count ?? 0
//    var islandsSet: Set<[Pair]> = Set<[Pair]>()
//    
//    var islandNodes: [Pair] = [Pair]()
//    
//    func dfs(i: Int, j: Int, deltaI: Int, deltaJ: Int) {
//        
//        islandNodes.append(Pair(first: i + deltaI, second: j + deltaJ))
//
//        for ii in -1 ... 1 {
//            for jj in -1 ... 1 {
//                let intI = i + ii
//                let intJ = j + jj
//                if intI >= 0 && intI < arrRow && intJ >= 0 && intJ < arrCol {
//                    if intArr[intI][intJ] == 1 {
//                        intArr[intI][intJ] = 2
//                        dfs(i: intI, j: intJ, deltaI: deltaI, deltaJ: deltaJ)
//                    }
//                }
//            }
//        }
//    }
//    
//    for row in 0 ..< arrRow {
//        for col in 0 ..< arrCol {
//            if intArr[row][col] == 1 {
//                intArr[row][col] = 2
//                islandNodes.removeAll()
//                dfs(i: row, j: col, deltaI: 0 - row, deltaJ: 0 - col)
//                islandsSet.insert(islandNodes)
//                print(islandsSet)
//                print("\n")
//            }
//        }
//    }
//
//    print(islandsSet)
//    return islandsSet.count
//}

func numberOfDistinctIslands(arr: [[Int]]) -> Int {
    
    var intArr = arr
    let arrRow = arr.count
    let arrCol = arr.first?.count ?? 0
    var islandsSet: Set<[Pair]> = Set<[Pair]>()
    
    var islandNodes: [Pair] = [Pair]()
    
    func dfs(i: Int, j: Int, deltaI: Int, deltaJ: Int) {
        
        islandNodes.append(Pair(first: i + deltaI, second: j + deltaJ))
        
        for ii in [-1, 1] {
            let intI = i + ii
            let intJ = j
            if intI >= 0 && intI < arrRow && intJ >= 0 && intJ < arrCol {
                if intArr[intI][intJ] == 1 {
                    intArr[intI][intJ] = 2
                    dfs(i: intI, j: intJ, deltaI: deltaI, deltaJ: deltaJ)
                }
            }
        }
        for jj in [-1, 1] {
            let intI = i
            let intJ = j + jj
            if intI >= 0 && intI < arrRow && intJ >= 0 && intJ < arrCol {
                if intArr[intI][intJ] == 1 {
                    intArr[intI][intJ] = 2
                    dfs(i: intI, j: intJ, deltaI: deltaI, deltaJ: deltaJ)
                }
            }
        }
        
    }
    
    for row in 0 ..< arrRow {
        for col in 0 ..< arrCol {
            if intArr[row][col] == 1 {
                intArr[row][col] = 2
                islandNodes.removeAll()
                dfs(i: row, j: col, deltaI: 0 - row, deltaJ: 0 - col)
                islandsSet.insert(islandNodes)
                print(islandsSet)
                print("\n")
            }
        }
    }

    print(islandsSet)
    return islandsSet.count
}

numberOfDistinctIslands(arr: [[1, 1, 0, 1, 1], [1, 0, 0, 0, 0], [0, 1, 1, 0, 0], [0, 0, 0, 1, 1], [1, 0, 0, 1, 0]])

extension String {
    subscript(offset: Int) -> String { String(self[index(startIndex, offsetBy: offset)]) }
}

let alphabetArray = (UnicodeScalar("a").value...UnicodeScalar("z").value).map { String(UnicodeScalar($0)!) }

//MARK: Word Ladder

let startWord = "hit"
let endWord = "cog"
let words = ["hot", "dot", "dog", "lot", "log", "cog"]

var set = Set<String>()

_ = words.map { set.insert($0) }

var queue = Queue<String>()
queue.push(ele: startWord)
queue.push(ele: "X")
var ansCount = 0
var intermediateAnsString = [String]()
while(queue.count() > 0) {
    if let popWord = queue.pop() {
        set.remove(popWord)
        for (index, char) in popWord.enumerated() {
            for alphabet in alphabetArray where alphabet != String(char) {
                var intWord = popWord
                let stringIndex = intWord.index(intWord.startIndex, offsetBy: index)
                intWord.replaceSubrange(stringIndex...stringIndex, with: alphabet)
                if set.contains(intWord) {
                    intermediateAnsString.append(intWord)
                    set.remove(intWord)
                    print(intWord)
                }
            }
        }
    }
    if queue.count() == 0 {
        if intermediateAnsString.count > 0 {
            ansCount += 1
            _ = intermediateAnsString.map { queue.push(ele: $0) }
            intermediateAnsString.removeAll()
        }
    }
}
let hdhf = startWord.replacingOccurrences(of: startWord[1], with: "a")



for char in "abcdefghijklmnopqrstuvwxyz" {
    print(char)
}


extension String {
    subscript(_ range: Range<Int>) -> String? {
        guard range.lowerBound >= 0 && range.upperBound < count else { return nil }
        
        let lowerBound = index(startIndex, offsetBy: range.lowerBound)
        let upperBound = index(startIndex, offsetBy: range.upperBound)
        
        return String(self[lowerBound ..< upperBound])
    }
}


func wordLadderV2(startWord: String, endWord: String, givenWord: [String]) -> Int {
    
    var count = 0
    
    var visArray: Set<String> = Set<String>()
    
    var queue: Queue<(String, Int)> = Queue<(String, Int)>()
    
    queue.push(ele: (startWord, 0))
    
    visArray.insert(startWord)
    
    while queue.count() != 0 {
        
        let word = queue.peek()!.0
        let count = queue.pop()!.1
        
        if word == endWord {
            return count
        }
        
        for index in 0 ..< word.count {
            
            for alphabet in "abcdefghijklmnopqrstuvwxyz" {
                let str: String
                if index == 0 {
                    str = String(alphabet) + (word[1..<word.count] ?? "")
                } else if index == (word.count - 1) {
                    str = (word[0..<index] ?? "") + String(alphabet)
                } else {
                    str = (word[0..<index] ?? "") + String(alphabet) + (word[(index + 1)..<word.count] ?? "")
                }
                print(str)
                if !visArray.contains(str) && givenWord.contains(str) {
                    queue.push(ele: (str, count + 1))
                }
            }
        }

    }
    

    return count
}

wordLadderV2(startWord: "hit", endWord: "cog", givenWord: ["hot", "dot", "dog", "lot", "log", "cog"])













func kahnAlgo(n: Int, pairs: [(Int, Int)]) -> [Int] {
    
    var adjDict: [Int: [Int]] = [:]
    
    var degree: [Int] = []
    
    for (src, dest) in pairs {
        if let existingNodes = adjDict[src] {
            adjDict[src]?.append(dest)
        } else {
            adjDict[src] = [dest]
        }
        degree[dest] += 1
    }
    
    var queue = Queue<Int>()
    
    for deg in degree where deg == 0 {
        queue.push(ele: deg)
    }
    
    var ansArr: [Int] = []

    while queue.count() != 0 {
        if let currentVertex = queue.pop() {
            ansArr.append(currentVertex)
            
            for edge in adjDict[currentVertex] ?? [] {
                degree[edge] -= 1
                if degree[edge] == 0 {
                    queue.push(ele: edge)
                }
            }
        }
    }
    
    return ansArr
}

final class Heap<T: Comparable> {
    private var arr: [T] = []
    
    func getParent(for i: Int) -> Int {
        ((i + 1) / 2) - 1
    }

    func getChildren(for i: Int) -> (Int, Int) {
        (2 * i + 1, 2 * i + 2)
    }
    
    func siftDown(i: Int) {
        let children = getChildren(for: i)
        
        var indexToSwap: Int = i
        
        if children.1 < arr.count, children.0 < arr.count {
            if arr[children.1] > arr[children.0] {
                indexToSwap = children.1
            } else {
                indexToSwap = children.0
            }
        } else if children.0 < arr.count {
            if arr[children.0] > arr[i] {
                indexToSwap = children.0
            }
        }
        
        if indexToSwap != i {
            arr.swapAt(i, indexToSwap)
            siftDown(i: indexToSwap)
        }
    }
    
    func siftUp(i: Int) {
        var indexToSwap: Int = i
        var par = getParent(for: i)
        
        if par >= 0, arr[i] < arr[par] {
            indexToSwap = par
        }
        
        if indexToSwap != i {
            arr.swapAt(i, indexToSwap)
            siftUp(i: par)
        }
    }

    func push(ele: T) {
        arr.append(ele)
        
        var index = arr.count - 1
        var par = getParent(for: index)
        
        while par >= 0 {
            siftDown(i: par)
            par -= 1
        }
    }

    func heapify() {
        let lastIndex = arr.count - 1
        
        var par = getParent(for: lastIndex)
        
        while par >= 0 {
            siftDown(i: par)
            par -= 1
        }
    }
    
}


func dijkstraAlgo(n: Int, pairs: [(Int, Int)], source: Int) -> [Int] {
    var distArr = Array(repeating: Int.max, count: n)
    distArr[source] = 0
    
    return distArr
}
