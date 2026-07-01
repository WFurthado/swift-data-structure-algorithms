import UIKit

/* Pattern 1
 * * * *
 * * * *
 * * * *
 * * * *
 */
func pattern1(rows: Int) {
    for _ in 1...rows {
        for _ in 1...rows {
            print("* ", terminator: "")
        }
        print("")
    }
}
print("Pattern 1")
pattern1(rows: 4)
print("----------------------------")

/* Pattern 2
 *
 * *
 * * *
 * * * *
 */
func pattern2(rows: Int) {
    for row in 1...rows {
        for _ in 1...row {
            print("* ", terminator: "")
        }
        print("")
    }
}

print("Pattern 2")
pattern2(rows: 4)
print("----------------------------")

/* Pattern 3
 * * * *
 * * *
 * *
 *
 */
func pattern3(rows: Int) {
    for row in 1...rows {
        let colCount = rows - row + 1
        for _ in 1...colCount {
            print("* ", terminator: "")
        }
        print("")
    }
}

print("Pattern 3")
pattern3(rows: 4)
print("----------------------------")

/* Pattern 4
 1
 1 2
 1 2 3
 1 2 3 4
 */
func pattern4(rows: Int) {
    for row in 1...rows {
        for col in 1...row {
            print("\(col) ", terminator: "")
        }
        print("")
    }
}

print("Pattern 4")
pattern4(rows: 4)
print("----------------------------")

/* Pattern 5
 *
 * *
 * * *
 * * * *
 * * * * *
 * * * *
 * * *
 * *
 *
 */
func pattern5(rows: Int) {
    for row in 1...(2*rows - 1) {
        if row <= rows {
            for _ in 1...row {
                print("* ", terminator: "")
            }
            print("")
        } else {
            let colCount = rows - (row - rows)
            for _ in 1...colCount {
                print("* ", terminator: "")
            }
            print("")
        }
    }
}

print("Pattern 5")
pattern5(rows: 5)
print("----------------------------")

/* Pattern 6
 * * * * *
   * * * *
     * * *
       * *
         *
 */
func pattern6(rows: Int) {
    for row in 1...rows {
        if row > 1 {
            for _ in 1...(row - 1) {
                print("  ", terminator: "")
            }
        }
        let colCount = rows - (row - 1)
        for _ in 1...colCount {
            print("* ", terminator: "")
        }
        print("")
    }
}

print("Pattern 6")
pattern6(rows: 5)
print("----------------------------")

/* Pattern 7
        *
      * *
    * * *
  * * * *
* * * * *
 */
func pattern7(rows: Int) {
    for row in 1...rows {
        if (rows - row) > 0 {
            for _ in 1...(rows - row) {
                print("  ", terminator: "")
            }
        }
        for _ in 1...row {
            print("* ", terminator: "")
        }
        print("")
    }
}

print("Pattern 7")
pattern7(rows: 5)
print("----------------------------")

/* Pattern 8
        *
      * * *
    * * * * *
  * * * * * * *
* * * * * * * * *
 */
func pattern8(rows: Int) {
    for row in 1...rows {
        if (rows - row) > 0 {
            for _ in 1...(rows - row) {
                print("  ", terminator: "")
            }
        }
        for _ in 1...(2 * row - 1) {
            print("* ", terminator: "")
        }
        print("")
    }
}

print("Pattern 8")
pattern8(rows: 5)
print("----------------------------")

/* Pattern 9
 * * * * * * * * *
   * * * * * * *
     * * * * *
       * * *
         *
 */
func pattern9(rows: Int) {
    for row in 1...rows {
        if (row - 1) > 0 {
            for _ in 1...(row - 1) {
                print("  ", terminator: "")
            }
        }
        for _ in 1...(2 * (rows - row + 1) - 1) {
            print("* ", terminator: "")
        }
        print("")
    }
}

print("Pattern 9")
pattern9(rows: 5)
print("----------------------------")

/* Pattern 10
 * * * * *
  * * * *
   * * *
    * *
     *
 */
func pattern10(rows: Int) {
    for row in 1...rows {
        if (row - 1) > 0 {
            for _ in 1...(row - 1) {
                print(" ", terminator: "")
            }
        }
        for col in 1...(2 * (rows - row + 1) - 1) {
            if col % 2 == 0 {
                print(" ", terminator: "")
            } else {
                print("*", terminator: "")
            }
        }
        print("")
    }
}

print("Pattern 10")
pattern10(rows: 5)
print("----------------------------")

/* Pattern 11
    *
   * *
  * * *
 * * * *
* * * * *
 */
func pattern11(rows: Int) {
    for row in 1...rows {
        if (rows - row) > 0 {
            for _ in 1...(rows - row) {
                print(" ", terminator: "")
            }
        }
        for col in 1...(2 * row - 1) {
            if col % 2 == 0 {
                print(" ", terminator: "")
            } else {
                print("*", terminator: "")
            }
        }
        print("")
    }
}

print("Pattern 11")
pattern11(rows: 5)
print("----------------------------")

/* Pattern 12
 * * * * *
  * * * *
   * * *
    * *
     *
     *
    * *
   * * *
  * * * *
 * * * * *
  */
 func pattern12(rows: Int) {
     for row in 1...rows {
         if (row - 1) > 0 {
             for _ in 1...(row - 1) {
                 print(" ", terminator: "")
             }
         }
         for col in 1...(2 * (rows - row + 1) - 1) {
             if col % 2 == 0 {
                 print(" ", terminator: "")
             } else {
                 print("*", terminator: "")
             }
         }
         print("")
     }
     for row in 1...rows {
         if (rows - row) > 0 {
             for _ in 1...(rows - row) {
                 print(" ", terminator: "")
             }
         }
         for col in 1...(2 * row - 1) {
             if col % 2 == 0 {
                 print(" ", terminator: "")
             } else {
                 print("*", terminator: "")
             }
         }
         print("")
     }
 }

 print("Pattern 12")
 pattern12(rows: 5)
 print("----------------------------")

/* Pattern 13
 * * * * *
  * * * *
   * * *
    * *
     *
     *
    * *
   * * *
  * * * *
 * * * * *
  */
 func pattern13(rows: Int) {
     for row in 1...rows {
         if (row - 1) > 0 {
             for _ in 1...(row - 1) {
                 print(" ", terminator: "")
             }
         }
         for col in 1...(2 * (rows - row + 1) - 1) {
             if (row == 1 || col == 1 || col == (2 * (rows - row + 1) - 1)) && (col % 2 != 0) {
                 print("*", terminator: "")
             } else {
                 print(" ", terminator: "")
             }
         }
         print("")
     }
     for row in 1...rows {
         if (rows - row) > 0 {
             for _ in 1...(rows - row) {
                 print(" ", terminator: "")
             }
         }
         for col in 1...(2 * row - 1) {
             if (row == rows || col == 1 || col == (2 * row - 1)) && (col % 2 != 0) {
                 print("*", terminator: "")
             } else {
                 print(" ", terminator: "")
             }
         }
         print("")
     }
 }

 print("Pattern 13")
 pattern13(rows: 5)
 print("----------------------------")

/* Pattern 14
    *
   * *
  * * *
 * * * *
* * * * *
 * * * *
  * * *
   * *
    *
 */
func pattern14(rows: Int) {
    for row in 1...rows {
        if (rows - row) > 0 {
            for _ in 1...(rows - row) {
                print(" ", terminator: "")
            }
        }
        for col in 1...(2 * row - 1) {
            if col % 2 == 0 {
                print(" ", terminator: "")
            } else {
                print("*", terminator: "")
            }
        }
        print("")
    }
    for row in 1...rows {
        if row != 1 {
            if (row - 1) > 0 {
                for _ in 1...(row - 1) {
                    print(" ", terminator: "")
                }
            }
            for col in 1...(2 * (rows - row + 1) - 1) {
                if col % 2 == 0 {
                    print(" ", terminator: "")
                } else {
                    print("*", terminator: "")
                }
            }
            print("")
        }
    }
}

print("Pattern 14")
pattern14(rows: 5)
print("----------------------------")

/* Pattern 15
        1
      2 1 2
    3 2 1 2 3
  4 3 2 1 2 3 4
5 4 3 2 1 2 3 4 5
 */
func pattern15(rows: Int) {
    for row in 1...rows {
        if (rows - row) > 0 {
            for _ in 1...(rows - row) {
                print("  ", terminator: "")
            }
        }
        var tempRow = row
        while tempRow >= 1 {
            print("\(tempRow) ", terminator: "")
            tempRow -= 1
        }
        tempRow += 2
        while tempRow <= row {
            print("\(tempRow) ", terminator: "")
            tempRow += 1
        }
        print("")
    }
}

print("Pattern 15")
pattern15(rows: 5)
print("----------------------------")

/* Pattern 16
 4  4  4  4  4  4  4
 4  3  3  3  3  3  4
 4  3  2  2  2  3  4
 4  3  2  1  2  3  4
 4  3  2  2  2  3  4
 4  3  3  3  3  3  4
 4  4  4  4  4  4  4
 */
func pattern16(rows: Int) {
    for row in 1...rows {
        for col in 1...rows {
            let arrInt = [row, col, rows - row + 1, rows - col + 1]
            let last = arrInt.sorted().last ?? 0
            print("\(last - 3)  ", terminator: "")
        }
        print("")
    }
}

print("Pattern 16")
pattern16(rows: 7)
print("----------------------------")

//MARK: print stars (recursive)
/*
 
 *****

 ****

 ***

 **

 *
 
 */

func printStar(n: Int) {
    for i in 0...(n - 1) {
        for _ in 0...(n - 1 - i) {
            print("*", terminator: "")
        }
        print("\n")
    }
}
printStar(n: 5)


func recursivePrintStar(r: Int, c: Int = 0) {
    if r == c {
        print("\n")
        recursivePrintStar(r: r - 1)
    } else if c < r {
        print("*", terminator: "")
        recursivePrintStar(r: r, c: c + 1)
    }
}

recursivePrintStar(r: 5)

//MARK: print reverse stars (recursive)

func printReverseStar(n: Int) {
    for i in 0...(n - 1) {
        for _ in 0...i {
            print("*", terminator: "")
        }
        print("\n")
    }
}
printReverseStar(n: 5)

func recursiveReversePrintStar(r: Int, c: Int = 0) {
    if r == c {
        recursiveReversePrintStar(r: r - 1)
        print("\n")
    } else if c < r {
        recursiveReversePrintStar(r: r, c: c + 1)
        print("*", terminator: "")
    }
}
recursiveReversePrintStar(r: 5)

func printpattern(n: Int) {
    for row in 0 ..< (2 * n - 1) {
        let j = (row < n) ? row + 1 : (2 * n - row - 1)
//        print(row)
        for _ in 0 ..< j {
            print("*", terminator: "")
        }
        print("\n")
    }
}
printpattern(n: 5)

print("****************************************")
/*
 1
 12
 123
 1234
 */
func printPattern(n: Int) {
    for i in 0...(n-1) {
        for j in 0...i {
            print("\(j + 1)", terminator: "")
        }
        print("")
    }
}
printPattern(n: 4)

print("****************************************")

/*
 1
 12
 123
 1234
 123
 12
 1
 */
func printPattern1(n: Int) {
    for i in 0..<(2 * n - 1) {
        let numOfStars = i < n ? (i + 1) : (2 * n - 1) - i
        for j in 1...numOfStars {
            print("\(j)", terminator: "")
        }
        print("")
    }
}
printPattern1(n: 4)

print("****************************************")

func printPattern2(n: Int) {
    for i in 0..<(2 * n - 1) {
        let numOfSpaces = i < n ? n - i - 1 : n - (2 * n - 1 - i)
        let numOfStars = i < n ? (i + 1) : (2 * n - 1) - i
        for _ in 0...numOfSpaces {
            print(" ", terminator: "")
        }
        for _ in 1...numOfStars {
            print("* ", terminator: "")
        }
        print("")
    }
}
printPattern2(n: 10)
