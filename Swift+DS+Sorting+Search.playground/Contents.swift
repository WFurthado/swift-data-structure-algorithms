import UIKit

let arrBS = [1, 2, 3, 4, 5, 6, 7, 8]
let eleBS = 3

func binarySearch(min: Int, max: Int) -> (Bool, Int) {
    if min > max {
        return (false, -1)
    }
    // let mid = (min + max) / 2 - might cause out of range issue
    let mid = min + (max - min) / 2

    if arrBS[mid] == eleBS {
        return (true, mid)
    } else if arrBS[mid] > eleBS {
        return binarySearch(min: min, max: mid - 1)
    } else if arrBS[mid] < eleBS {
        return binarySearch(min: mid + 1, max: max)
    }
    return (false, -1)
}

//MARK: Order agnostics
// For Binary search array sd be sorted, but can be acsending or descending, to check best approach would be checking forst and last element, if >, ascending otherwise descending
let tupleBS = binarySearch(min: 0, max: arrBS.count)
print(tupleBS)


let arrBS1 = [1, 2, 3, 4, 5, 16, 57, 68]
let eleBS1 = 55

func binarySearchCeil(min: Int, max: Int) -> (Bool, Int) {
    if min >= max {
        return (false, max)
    }
    // let mid = (min + max) / 2 - might cause out of range issue
    let mid = min + (max - min) / 2

    if arrBS[mid] == eleBS1 {
        return (true, mid)
    } else if arrBS[mid] > eleBS1 {
        return binarySearchCeil(min: min, max: mid)
    } else if arrBS[mid] < eleBS1 {
        return binarySearchCeil(min: mid+1, max: max)
    }
    return (false, -1)
}

let tupleBS1 = binarySearchCeil(min: 0, max: arrBS.count)
print(tupleBS1)

//MARK: Merge Sort

var mergeSortArr = [8, 3, 10, 7, 5, 2, 77, 88, 34, 23, 56, 3]

func merge(l: Int, r: Int, m: Int) {
    let leftCount = m - l + 1
    let rightCount = r - m
    var i = 0, j = 0, k = 0
    var leftArr = [Int]()
    var rightArr = [Int]()

    for x in 0..<leftCount {
        leftArr.append(mergeSortArr[l + x])
    }
    for y in 0..<rightCount {
        rightArr.append(mergeSortArr[m + 1 + y])
    }
    while (i < leftCount && j < rightCount) {
        if leftArr[i] < rightArr[j] {
            mergeSortArr[l + k] = leftArr[i]
            i += 1
        } else {
            mergeSortArr[l + k] = rightArr[j]
            j += 1
        }
        k += 1
    }

    while i < leftCount {
        mergeSortArr[l + k] = leftArr[i]
        i += 1
        k += 1
    }
    while j < rightCount {
        mergeSortArr[l + k] = rightArr[j]
        j += 1
        k += 1
    }
}

func mergeSort(l: Int, r: Int) {
    if l < r {
        let mid = l + ((r - l) / 2)
        mergeSort(l: l, r: mid)
        mergeSort(l: mid + 1, r: r)
        merge(l: l, r: r, m: mid)
    }
}

mergeSort(l: 0, r: mergeSortArr.count - 1)
print(mergeSortArr)

//MARK: Quick Sort

var quickSortArr = [8, 3, 10, 99, 7, 5, 2, 77, 88, 34, 23, 56, 40]

func partition(left: Int, right: Int) -> Int {
    let pivot = quickSortArr[right]

    var i = left
    var j = left
    
    while j < right {
        if quickSortArr[j] < pivot {
            let temp = quickSortArr[i]
            quickSortArr[i] = quickSortArr[j]
            quickSortArr[j] = temp
            i += 1
        }
        j += 1
    }
    
    let temp = quickSortArr[i]
    quickSortArr[i] = quickSortArr[right]
    quickSortArr[right] = temp

    return i
}

func quickSort(left: Int, right: Int) {
    if left < right {
        let partition = partition(left: left, right: right)
        quickSort(left: left, right: partition - 1)
        quickSort(left: partition + 1, right: right)
    }
}

quickSort(left: 0, right: quickSortArr.count - 1)
print(quickSortArr)

//MARK: Bubble sort recursive

var recursiveBubbleSortArr = [5, 6, 2, 3, 1, 9, 4]
func recursiveBubbleSort(r: Int, c: Int = 0) {
    if r == c {
        recursiveBubbleSort(r: r - 1)
    } else if c < r {
        if recursiveBubbleSortArr[c] > recursiveBubbleSortArr[c + 1] {
            let temp = recursiveBubbleSortArr[c]
            recursiveBubbleSortArr[c] = recursiveBubbleSortArr[c + 1]
            recursiveBubbleSortArr[c + 1] = temp
        }
        recursiveBubbleSort(r: r, c: c + 1)
    }
}

recursiveBubbleSort(r: recursiveBubbleSortArr.count - 1)
print(recursiveBubbleSortArr)

//MARK: Selection sort recursive

var recursiveSelectionSortArr = [5, 6, 2, 3, 1, 9, 4, 0]
func recursiveSelectionSort(r: Int, c: Int = 0, largestIndex: Int = 0) {
    if r == c {
        if recursiveSelectionSortArr[c] < recursiveSelectionSortArr[largestIndex] {
            let temp = recursiveSelectionSortArr[c]
            recursiveSelectionSortArr[c] = recursiveSelectionSortArr[largestIndex]
            recursiveSelectionSortArr[largestIndex] = temp
        }
        recursiveSelectionSort(r: r - 1, largestIndex: 0)
    } else if c < r {
        if recursiveSelectionSortArr[c] > recursiveSelectionSortArr[largestIndex] {
            recursiveSelectionSort(r: r, c: c + 1, largestIndex: c)
        } else {
            recursiveSelectionSort(r: r, c: c + 1, largestIndex: largestIndex)
        }
    }
}

recursiveSelectionSort(r: recursiveSelectionSortArr.count - 1)
print(recursiveSelectionSortArr)

//MARK: Cycle sort

//var cycleSortArr = [10, 5, 7, 2, 9, 4, 8, 1, 6, 3]
//var cycleSortArr = [3, 5, 2, 1, 4]
//var cycleSortArr = [6, 5, 4, 1, 2, 3]
var cycleSortArr = [8, 7, 1, 2, 6, 3, 5, 4]

var currentIndex = 0

let cycleSortArrCount = cycleSortArr.count

for _ in 1...(cycleSortArrCount-1) {
    if cycleSortArr[currentIndex] != currentIndex + 1 {
        let temp = cycleSortArr[currentIndex]
        cycleSortArr[currentIndex] = cycleSortArr[temp - 1]
        cycleSortArr[temp - 1] = temp
    } else {
        currentIndex += 1
    }
}
print(cycleSortArr)

//MARK: missing number

//var cycleSortArr = [10, 5, 7, 2, 9, 4, 8, 1, 6, 3]
//var cycleSortArr1 = [3, 5, 1, 0, 8, 6, 7, 2]
//var cycleSortArr = [6, 5, 4, 1, 2, 3]
var cycleSortArr1 = [3, 5, 1, 0, 8, 6, 7, 2]

var currentIndex1 = 0

let cycleSortArrCount1 = cycleSortArr1.count

while currentIndex1 < cycleSortArrCount1 {
    if cycleSortArr1[currentIndex1] != currentIndex1 && cycleSortArr1[currentIndex1] <= cycleSortArrCount1 - 1 {
        let temp = cycleSortArr1[currentIndex1]
        cycleSortArr1[currentIndex1] = cycleSortArr1[temp]
        cycleSortArr1[temp] = temp
    } else {
        currentIndex1 += 1
    }
}
for (index, value) in cycleSortArr1.enumerated() where value != (index) {
    print("MISing 2:: \(index)")
}

//MARK: Missing number 2

//var cycleSortArr = [10, 5, 7, 2, 9, 4, 8, 1, 6, 3]
var cycleSortArr2 = [3, 4, 2, 1, 4, 3]
//var cycleSortArr = [6, 5, 4, 1, 2, 3]

var currentIndex2 = 0

let cycleSortArrCount2 = cycleSortArr2.count

while currentIndex2 < cycleSortArrCount2 {
    let temp = cycleSortArr2[currentIndex2]
    if temp != currentIndex2 + 1 && temp != cycleSortArr2[temp - 1] {
        cycleSortArr2[currentIndex2] = cycleSortArr2[temp - 1]
        cycleSortArr2[temp - 1] = temp
    } else {
        currentIndex2 += 1
    }
}
for (index, value) in cycleSortArr2.enumerated() where value != (index + 1) {
    print("MISing 3:: \(index + 1)")
}

//MARK: Find all duplicates

//var cycleSortArr = [10, 5, 7, 2, 9, 4, 8, 1, 6, 3]
var cycleSortArr3 = [3, 4, 2, 1, 4, 3]
//var cycleSortArr = [6, 5, 4, 1, 2, 3]

var currentIndex3 = 0

let cycleSortArrCount3 = cycleSortArr3.count

while currentIndex3 < cycleSortArrCount3 {
    let temp = cycleSortArr3[currentIndex3]
    if temp != currentIndex3 + 1 && temp != cycleSortArr3[temp - 1] {
        cycleSortArr3[currentIndex3] = cycleSortArr3[temp - 1]
        cycleSortArr3[temp - 1] = temp
    } else {
        currentIndex3 += 1
    }
}
for (index, value) in cycleSortArr3.enumerated() where value != (index + 1) {
    print("Duplicate 4:: \(value)")
}

//MARK: Find all duplicates & missing numbers

//var cycleSortArr = [10, 5, 7, 2, 9, 4, 8, 1, 6, 3]
var cycleSortArr4 = [3, 4, 2, 1, 4, 3]
//var cycleSortArr = [6, 5, 4, 1, 2, 3]

var currentIndex4 = 0

let cycleSortArrCount4 = cycleSortArr4.count

while currentIndex4 < cycleSortArrCount4 {
    let temp = cycleSortArr4[currentIndex4]
    if temp != currentIndex4 + 1 && temp != cycleSortArr4[temp - 1] {
        cycleSortArr4[currentIndex4] = cycleSortArr4[temp - 1]
        cycleSortArr4[temp - 1] = temp
    } else {
        currentIndex4 += 1
    }
}
for (index, value) in cycleSortArr4.enumerated() where value != (index + 1) {
    print("Duplicate 5:: \(value)")
    print("Missing 5:: \(index+1)")
}


//MARK: Find first missing +ve number

//var cycleSortArr = [10, 5, 7, 2, 9, 4, 8, 1, 6, 3]
//var cycleSortArr5 = [3, 4, 2, -1, -4, 3]
var cycleSortArr5 = [6, 5, 4, 1]

var currentIndex5 = 0

let cycleSortArrCount5 = cycleSortArr5.count

while currentIndex5 < cycleSortArrCount5 {
    let temp = cycleSortArr5[currentIndex5]
    if temp != currentIndex5 + 1 && temp > 0 && temp < cycleSortArrCount5 && temp != cycleSortArr5[temp - 1] {
        cycleSortArr5[currentIndex5] = cycleSortArr5[temp - 1]
        cycleSortArr5[temp - 1] = temp
    } else {
        currentIndex5 += 1
    }
}
for (index, value) in cycleSortArr5.enumerated() where value != (index + 1) {
    print("Missing 6:: \(index + 1)")
    break
}

//MARK: Count Inversions
//MARK: Reverse Pair - ame logic as count inversion, just before adding count just iterate and check for 2*current > or not

var countInversionArr = [5, 3, 2, 4, 1]
var inversionCount: Int = 0

func countInversionMerge(l: Int, r: Int, m: Int) {
    let leftCount = m - l + 1
    let rightCount = r - m
    var i = 0, j = 0, k = 0
    var leftArr = [Int]()
    var rightArr = [Int]()

    for x in 0..<leftCount {
        leftArr.append(countInversionArr[l + x])
    }
    for y in 0..<rightCount {
        rightArr.append(countInversionArr[m + 1 + y])
    }
    while (i < leftCount && j < rightCount) {
        if leftArr[i] < rightArr[j] {
            countInversionArr[l + k] = leftArr[i]
            i += 1
        } else {
            countInversionArr[l + k] = rightArr[j]
            inversionCount += (leftCount - i)
            print("ARRAYY : \(leftArr) \(rightArr) \(leftCount - i)")
            j += 1
        }
        k += 1
    }

    while i < leftCount {
        countInversionArr[l + k] = leftArr[i]
        i += 1
        k += 1
    }
    while j < rightCount {
        countInversionArr[l + k] = rightArr[j]
        j += 1
        k += 1
    }
}

func countInversionMergeSort(l: Int, r: Int) {
    if l < r {
        let mid = l + ((r - l) / 2)
        countInversionMergeSort(l: l, r: mid)
        countInversionMergeSort(l: mid + 1, r: r)
        countInversionMerge(l: l, r: r, m: mid)
    }
}

countInversionMergeSort(l: 0, r: countInversionArr.count - 1)
print(countInversionArr)
print(inversionCount)


//MARK: min in rorated sorted array [unique elements]

func minInRotatedSortedArray(arr: [Int]) -> Int {
    
    var minInArr: Int = 0
    
    func binarySearchQ(min: Int, max: Int) {
        if min >= max {
            return
        }
        // let mid = (min + max) / 2 - might cause out of range issue
        let mid = min + (max - min) / 2
        minInArr = arr[mid]
        if arr[min] < arr[mid] && arr[mid] < arr[max] {
            binarySearchQ(min: min, max: mid)
        } else {
            binarySearchQ(min: mid + 1, max: max)
        }
    }
    binarySearchQ(min: 0, max: arr.count - 1)

    return minInArr
}

minInRotatedSortedArray(arr: [4, 5, 6, 7, 0, 1, 2])
minInRotatedSortedArray(arr: [4, 5, 6, 7])


//MARK: Search in 2D Array

let search2DArr = [[3, 4, 6, 8], [10, 12, 13, 15], [17, 19, 26, 28]]

func searchIn2DArray(arr: [[Int]], key: Int) -> Bool {
    if arr.count == 0 { return false}
    
    let rowCount = arr.count
    let colCount = arr.first?.count ?? 0
    
    var low = 0
    var high = (rowCount * colCount) - 1
    var mid = low + (high - low) / 2
    
    while (low <= high) {
        let row = mid / colCount
        let col = mid % colCount
        
        let currentMid = arr[row][col]
        if currentMid == key {
            return true
        } else if currentMid > key {
            high = mid - 1
        } else {
            low = mid + 1
        }
        mid = low + (high - low) / 2
    }
    
    return false
}

searchIn2DArray(arr: search2DArr, key: 18)
searchIn2DArray(arr: search2DArr, key: 4)
searchIn2DArray(arr: search2DArr, key: 33)
