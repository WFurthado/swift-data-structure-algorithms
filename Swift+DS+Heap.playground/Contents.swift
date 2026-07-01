import UIKit

// Implement Heap data structure

enum HeapType {
    case min
    case max
}

struct IntIntHeapPair: Comparable {
    let first: Int
    let second: Int
    
    init(_ first: Int, _ second: Int) {
        self.first = first
        self.second = second
    }

    static func < (lhs: IntIntHeapPair, rhs: IntIntHeapPair) -> Bool {
        lhs.first < rhs.first
    }

    static func == (lhs: IntIntHeapPair, rhs: IntIntHeapPair) -> Bool {
        lhs.first == rhs.first && lhs.second == rhs.second
    }
}

final class Heap<T: Comparable> {
    var type: HeapType = .max
    var arr: [T] = []

    func getParent(of index: Int) -> Int {
        ((index + 1) / 2) - 1
    }
    
    func getChilds(of index: Int) -> (left: Int, right: Int) {
        (2 * index + 1, 2 * index + 2)
    }

    func insert(_ element: T) {
        arr.append(element)
        siftUp(index: arr.count - 1)
    }
     
    func shouldSwap(curIndex: Int, parent: Int) -> Bool {
        switch type {
        case .max: arr[curIndex] > arr[parent]
        case .min: arr[curIndex] < arr[parent]
        }
    }

    func remove() -> T? {
        guard !arr.isEmpty else { return nil }
        arr.swapAt(0, arr.count - 1)
        let last = arr.last ?? nil
        arr = arr.dropLast()
        if arr.count > 0 {
            siftDown(index: 0)
        }
        return last
    }
    
    func siftUp(index: Int) {
        let parent = getParent(of: index)
        if parent >= 0, shouldSwap(curIndex: index, parent: parent) {
            arr.swapAt(index, parent)
            siftUp(index: parent)
        }
    }

    func siftDown(index: Int) {
        let (left, right) = getChilds(of: index)
        var indexToSwapWith: Int = index
        
        if left < arr.count, right < arr.count {
            // Wrong fn name here -- this check checks max between right and left
            // if right > left returns true
            if shouldSwap(curIndex: left, parent: right) {
                indexToSwapWith = left
            } else {
                indexToSwapWith = right
            }
        } else if left < arr.count {
            indexToSwapWith = left
        }

        if indexToSwapWith < arr.count, !shouldSwap(curIndex: indexToSwapWith, parent: index) {
            indexToSwapWith = index
        }
        
        if indexToSwapWith != index {
            arr.swapAt(indexToSwapWith, index)
            siftDown(index: indexToSwapWith)
        }
    }

    func heapify() {
        var parent = getParent(of: arr.count - 1)
        var i = parent
        
        while i >= 0 {
            siftDown(index: i)
            i -= 1
        }
    }
}

let heap = Heap<Int>()
heap.arr = [50, 30, 20, 15, 10, 8, 16]

heap.insert(60)

heap.remove()
print(heap.arr)

heap.arr = [10, 20, 15, 12, 40, 25, 30, 18]
heap.heapify()
print(heap.arr)



let heap2 = Heap<IntIntHeapPair>()

heap2.arr = [IntIntHeapPair(10, 1), IntIntHeapPair(20, 2), IntIntHeapPair(15, 3), IntIntHeapPair(12, 4), IntIntHeapPair(40, 5), IntIntHeapPair(25, 6), IntIntHeapPair(30, 7), IntIntHeapPair(18, 8)]

heap2.heapify()
print(heap2.arr)


////extension (Int, String): Comparable {
////    public static func < (lhs: (Int, String), rhs: (Int, String)) -> Bool {
////        lhs.0 < rhs.0   // again compare by first
////    }
////    
////    public static func == (lhs: (Int, String), rhs: (Int, String)) -> Bool {
////        lhs.0 == rhs.0 && lhs.1 == rhs.1
////    }
////}
//
//let heap3 = Heap<(Int, String)>()
//heap3.arr = [(10, "a"), (20, "b"), (15, "c"), (12, "d"), (40, "e"), (25, "f"), (30, "g"), (18, "h")]
//
//heap3.heapify()
//
//print(heap3.arr)


let sett: Set<Int> = [1, 2, 3, 4, 5]

final class Settt: Hashable {
    let id: Int
    let name: String
    
    init(id: Int, name: String) {
        self.id = id
        self.name = name
    }
    
    func hash(into hasher: inout Hasher) {
        return hasher.combine(id)
    }

    static func == (lhs: Settt, rhs: Settt) -> Bool {
        lhs.id == rhs.id
    }
}

var set2: Set<Settt> = [Settt(id: 1, name: "A"), Settt(id: 2, name: "B"), Settt(id: 3, name: "C")]

print(set2.count)

set2.insert(Settt(id: 4, name: "D"))

print(set2.count)

set2.insert(Settt(id: 1, name: "E"))

print(set2.count)

print(set2)


var arr = [1, 2, 3, 4]

print(arr)

arr.append(1)

print(arr)

arr.append(contentsOf: [4, 5])

print(arr)


//
enum Direction: Hashable {
    case north, south, east, west
}

var dirSet: Set<Direction> = [.north, .east]

dirSet.insert(.east)
dirSet.insert(.west)

dirSet.count


var dict = [String: Int]()
dict["a"] = 1
dict["b"] = 2
dict["c"] = 3

print(dict)

dict.removeValue(forKey: "a")
print(dict)


print(dict.values)
print(dict.keys)

for (i, j) in dict {
    print("\(i) \(j)")
}
