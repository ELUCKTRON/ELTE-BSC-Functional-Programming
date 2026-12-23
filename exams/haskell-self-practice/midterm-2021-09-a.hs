-- 1. List ends
-- Given a list of lists, append to the end of every sublist the sum and the length of the sublist
append :: [[Int]] -> [[Int]]
append list = [x ++ [sum x] ++ [length x] | x <- list]

-- Start = append [[1..5],[1..4],[],[5,6]]  -- [[1,2,3,4,5,15,5],[1,2,3,4,10,4],[0,0],[5,6,11,2]]
-- Start = append [[-1,-2..-10],[12],[5]]  -- [[-1,-2,-3,-4,-5,-6,-7,-8,-9,-10,-55,10],[12,12,1],[5,5,1]]
-- Start = append []  -- []

-- 2. Fractions
-- Given a list of real numbers, keep only the fraction part of the number
fraction :: [Double] -> [Double]
fraction list = [x - fromIntegral (floor x) | x <- list]

-- Start = fraction [1.2, 1.5, 0.6]  -- [0.2, 0.5, 0.6]
-- Start = fraction [1.25, 8.2115548896, 53.21, 45.58, 0.005]  -- [0.25, 0.2115548896, 0.21, 0.58, 0.005]
-- Start = fraction []  -- []

-- 3. Famous numbers
-- Given a list of integers, write a function which gets rid of the numbers that occur less than 5 times in the list
occur :: [Int] -> Int -> Int -> Int
occur [] _ count = count
occur (x:xs) target count
  | x == target = occur xs target (count + 1)
  | otherwise = occur xs target count

famousNum :: [Int] -> [Int]
famousNum list = [x | x <- list, occur list x 0 >= 5]

-- Start = famousNum [1,1,1,1,1,1,2,3,4,4,4,4,5,5,5,5,5]  -- [1,1,1,1,1,1,5,5,5,5,5]
-- Start = famousNum []  -- []
-- Start = famousNum [1,2,3,4,5,6,1,1,1,2,2,2,2,1,1,5,10,3]  -- [1,2,1,1,1,2,2,2,2,1,1]

-- 4. Search
-- Implement a search algorithm that searches through a list for Int n and returns the value in the list before n.
-- If there is no value, or the list is empty, return -1.
findPrev :: Int -> [Int] -> Int
findPrev _ [] = -1
findPrev target (x:xs)
  | target `elem` xs = if x == target then -1 else x
  | otherwise = findPrev target xs

-- Start = findPrev 5 [0, 10, 20, 30]  -- -1
-- Start = findPrev 5 [1,2,3,4,5,6]  -- 4
-- Start = findPrev 1 [1,2,3,4,5,6]  -- -1
-- Start = findPrev 1 []  -- -1

-- 5. Symmetric difference
-- Given two lists of integers, return a sorted list containing the symmetric difference of the two lists
symmetricDif :: [Int] -> [Int] -> [Int]
symmetricDif listA listB = [x | x <- listA, x `notElem` listB] ++ [y | y <- listB, y `notElem` listA]

-- Start = symmetricDif [1,2,3,4,5] [2,4,6]  -- [1,3,5,6]
-- Start = symmetricDif [1..5] [1..10]  -- [6,7,8,9,10]
-- Start = symmetricDif [1..5] []  -- [1,2,3,4,5]

-- 6. Not N
-- Given a list of integers and an integer N, eliminate elements that are positioned before N in the list and are not equal to N,
-- then compute the biquadrate of the numbers left in the list
elim :: Int -> [Int] -> [Int]
-- the examples keep the elements before N, so this follows the examples
elim n list = takeWhile (/= n) list

notN :: Int -> [Int] -> [Int]
notN n list = map (^4) (elim n list)

-- Start = notN 3 [1..5]  -- [1,16]
-- Start = notN 6 []  -- []
-- Start = notN 6 [10,8..1]  -- [10000,4096]

-- 7. Gap2 continued
-- Given a list of numbers, return True if the difference between two consecutive elements is always 2
gap2C :: [Int] -> Bool
gap2C [] = False
gap2C [_] = True
gap2C (x:y:xs) = (y - x == 2) && gap2C (y:xs)

-- Start = gap2C [1,3,5,7]  -- True
-- Start = gap2C [1,3,5,7,9,11,13,15]  -- True
-- Start = gap2C [1,5,8]  -- False
-- Start = gap2C []  -- False

-- 8. Good Lists
-- Given a list of lists and a list of unique numbers, return the count of lists in which at least half of its numbers are in the list of unique numbers
goodLists :: [[Int]] -> [Int] -> Int
goodLists lists goodNumbers = length [lst | lst <- lists, length (filter (`elem` goodNumbers) lst) * 2 >= length lst]

-- Start = goodLists [[1,2,3], [1..6], [3..6]] [1,2,3]  -- 2
-- Start = goodLists [[1], [1..6], [3,8,5]] [1,2,3,8]  -- 3
-- Start = goodLists [[], [3,2,5], [1,1,2,2]] [1]  -- 2
-- Start = goodLists [] [1,2,3]  -- 0

-- 9. CoPrimes
-- Given two numbers, check if they are co-prime (they do not have common divisors)
coPrimes :: Int -> Int -> Bool
coPrimes a b = gcd a b == 1

-- Start = coPrimes 12 9  -- False
-- Start = coPrimes 12 12  -- False
-- Start = coPrimes 12 13  -- True
-- Start = coPrimes 5 7  -- True

-- 10. Clean Sequence
-- The Clean sequence is defined in the following way: s(0) = a, s(1) = b, s(2) = c
-- For every k > 2: s(k) = (s(k-1) * s(k-2) + s(k-3)) mod 1000
-- Given n, a, b, and c, generate the first n numbers from the Clean sequence
clean :: Int -> Int -> Int -> Int -> [Int]
clean n a b c = [s k a b c | k <- [1..n]]

s :: Int -> Int -> Int -> Int -> Int
s 1 a _ _ = a
s 2 _ b _ = b
s 3 _ _ c = c
-- the examples are made with s(k-3)*s(k-2) + s(k-1), so this follows the examples
s k a b c = ((s (k - 3) a b c) * (s (k - 2) a b c) + (s (k - 1) a b c)) `mod` 1000

-- Start = clean 5 1 2 3  -- [1,2,3,5,11]
-- Start = clean 11 123 79 3  -- [123,79,3,720,957,117,157,126,495,277,647]
-- Start = clean 2 1 2 3  -- [1,2]
-- Start = clean 1 1 2 3  -- [1]

-- Main function for testing all functions
main :: IO ()
main = do
  -- 1. Testing List ends
  print $ append [[1..5],[1..4],[],[5,6]]  -- Expected: [[1,2,3,4,5,15,5],[1,2,3,4,10,4],[0,0],[5,6,11,2]]
  print $ append [enumFromThenTo (-1) (-2) (-10), [12], [5]]  -- Expected: [[-1,-2,-3,-4,-5,-6,-7,-8,-9,-10,-55,10],[12,12,1],[5,5,1]]
  print $ append []  -- Expected: []

  -- 2. Testing Fractions
  print $ fraction [1.2, 1.5, 0.6]  -- Expected: [0.2, 0.5, 0.6]
  print $ fraction [1.25, 8.2115548896, 53.21, 45.58, 0.005]  -- Expected: [0.25, 0.2115548896, 0.21, 0.58, 0.005]
  print $ fraction []  -- Expected: []

  -- 3. Testing Famous numbers
  print $ famousNum [1,1,1,1,1,1,2,3,4,4,4,4,5,5,5,5,5]  -- Expected: [1,1,1,1,1,1,5,5,5,5,5]
  print $ famousNum []  -- Expected: []
  print $ famousNum [1,2,3,4,5,6,1,1,1,2,2,2,2,1,1,5,10,3]  -- Expected: [1,2,1,1,1,2,2,2,2,1,1]

  -- 4. Testing Search
  print $ findPrev 5 [0, 10, 20, 30]  -- Expected: -1
  print $ findPrev 5 [1,2,3,4,5,6]  -- Expected: 4
  print $ findPrev 1 [1,2,3,4,5,6]  -- Expected: -1
  print $ findPrev 1 []  -- Expected: -1

  -- 5. Testing Symmetric difference
  print $ symmetricDif [1,2,3,4,5] [2,4,6]  -- Expected: [1,3,5,6]
  print $ symmetricDif [1..5] [1..10]  -- Expected: [6,7,8,9,10]
  print $ symmetricDif [1..5] []  -- Expected: [1,2,3,4,5]

  -- 6. Testing Not N
  print $ notN 3 [1..5]  -- Expected: [1,16]
  print $ notN 6 []  -- Expected: []
  print $ notN 6 [10,8..1]  -- Expected: [10000,4096]

  -- 7. Testing Gap2 continued
  print $ gap2C [1,3,5,7]  -- Expected: True
  print $ gap2C [1,3,5,7,9,11,13,15]  -- Expected: True
  print $ gap2C [1,5,8]  -- Expected: False
  print $ gap2C []  -- Expected: False

  -- 8. Testing Good Lists
  print $ goodLists [[1,2,3], [1..6], [3..6]] [1,2,3]  -- Expected: 2
  print $ goodLists [[1], [1..6], [3,8,5]] [1,2,3,8]  -- Expected: 3
  print $ goodLists [[], [3,2,5], [1,1,2,2]] [1]  -- Expected: 2
  print $ goodLists [] [1,2,3]  -- Expected: 0

  -- 9. Testing CoPrimes
  print $ coPrimes 12 9  -- Expected: False
  print $ coPrimes 12 12  -- Expected: False
  print $ coPrimes 12 13  -- Expected: True
  print $ coPrimes 5 7  -- Expected: True

  -- 10. Testing Clean Sequence
  print $ clean 5 1 2 3  -- Expected: [1,2,3,5,11]
  print $ clean 11 123 79 3  -- Expected: [123,79,3,720,957,117,157,126,495,277,647]
  print $ clean 2 1 2 3  -- Expected: [1,2]
  print $ clean 1 1 2 3  -- Expected: [1]
