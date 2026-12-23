-- PT4
-- Given a function and a 2-D list of integers.
-- Return the 2-D list by applying the given function
-- to each sublist that doesn't contain a negative number.
-- If the sublist contains a negative number, do not apply the function or include it in the output.
--
-- Example:
-- doubleAll and [[4,3,2,5,4,3],[1,0,9,0,7,3,2],[4,7,9,-4], [-8,6,1]]
-- result => [doubleAll [4,3,2,5,4,3], doubleAll [1,0,9,0,7,3,2]]
--          => [[8,6,4,10,8,6], [2,0,18,0,14,6,4]]

-- Doubles all elements in a list
doubleAll :: [Int] -> [Int]
doubleAll ls = map (* 2) ls

-- Applies a function to each sublist that doesn't contain a negative number
oneToAll :: ([Int] -> [a]) -> [[Int]] -> [[a]]
oneToAll f list = [f x | x <- list, all (>= 0) x]

-- Testing PT4
-- Start = oneToAll doubleAll [[4,3,2,5,4,3],[1,0,9,0,7,3,2],[4,7,9,-4], [-8,6,1]]
-- Expected Output: [[8,6,4,10,8,6], [2,0,18,0,14,6,4]]


-- PT5
-- Given a list of tuples (Int, Int, Int), representing (start, end, times).
-- Generate a 2-D list by transforming each tuple into a list [start, start+times, ..., last]
-- where last <= end (if times is positive) or last >= end (if times is negative).
--
-- Example: [(0,40,10),(2,16,2),(20,50,3),(13,2,-2)]
-- (0,40,10) => [0, 10, 20, 30, 40]
-- (2,13,2) => [2, 4, 6, 8, 10, 12]
-- (20,50,3) => [20, 23, 26, ..., 50]
-- (13,2,-2) => [13, 11, 9, 7, 5, 3]

tupleToList :: [(Int, Int, Int)] -> [[Int]]
tupleToList list = [ [x, x + z .. y] | (x, y, z) <- list ]

-- Testing PT5
-- Start = tupleToList [(0,40,10),(2,13,2),(20,50,3)]
-- Expected Output: [[0,10,20,30,40], [2,4,6,8,10,12], [20,23,26,29,32,35,38,41,44,47,50]]
-- Start = tupleToList [(40,0,-10),(13,2,-2),(50, 50,2)]
-- Expected Output: [[40,30,20,10,0], [13,11,9,7,5,3], [50]]

-- Main function to test both PT4 and PT5
main :: IO ()
main = do
    -- Testing PT4: oneToAll
    print $ oneToAll doubleAll [[4,3,2,5,4,3],[1,0,9,0,7,3,2],[4,7,9,-4], [-8,6,1]]
    -- Expected Output: [[8,6,4,10,8,6], [2,0,18,0,14,6,4]]

    -- Testing PT5: tupleToList
    print $ tupleToList [(0,40,10),(2,13,2),(20,50,3)]
    -- Expected Output: [[0,10,20,30,40], [2,4,6,8,10,12], [20,23,26,29,32,35,38,41,44,47,50]]
    print $ tupleToList [(40,0,-10),(13,2,-2),(50, 50,2)]
    -- Expected Output: [[40,30,20,10,0], [13,11,9,7,5,3], [50]]
