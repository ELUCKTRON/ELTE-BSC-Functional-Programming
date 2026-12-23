
-- 1. Armstrong number
-- If sum of cubes of each digit of the number is equal to the number itself,
-- then the number is called an Armstrong number.
-- 153 = 1^3 + 5^3 + 3^3
-- Given a positive integer number, write a function to determine whether it is
-- an Armstrong number or not.

armstrong :: Int -> Bool
armstrong x = sum [read [c] ^ 3 | c <- show x] == x

-- 2. Occurrences
-- Given a list of integers, replace every element in the list with its number
-- of occurrences in the list.

occ :: Int -> [Int] -> Int
occ y [] = 0
occ y (x:xs)
  | x == y    = 1 + occ y xs
  | otherwise = occ y xs

occNum :: [Int] -> [Int]
occNum list = [occ x list | x <- list]

-- 3. Gap2
-- Given a list of numbers, convert the list in such a way that
-- the difference between two consecutive elements is always 2,
-- you may have to add numbers in order to achieve that.
-- e.g: [1,5,8] = [1,3,5,7,9]

gap2 :: [Int] -> [Int]
gap2 [] = []
gap2 list = [head list, head list + 2 .. last list + 1]

-- 4. Not Palindrome
-- Given a list of lists of integers, write a function that gets rid of Palindrome numbers.
-- A palindrome number is a number that can be read from left to right or
-- from right to left and gets the same number, e.g., 12521 is a palindrome number.

getRidPal :: [[Int]] -> [[Int]]
getRidPal list = [ [y | y <- x, show y /= reverse (show y)] | x <- list ]


-- 5. Not Primes
-- Given a list of integers, write a function which removes the prime numbers from the list.
-- There will be no negative integers and consider the number 1 not a prime.

prime :: Int -> Bool
prime 1 = False
prime x = all (\y -> x `mod` y /= 0) [2..(floor . sqrt $ fromIntegral x)]


removeNotPrime :: [Int] -> [Int]
removeNotPrime list = [x | x <- list, not (prime x)]

-- 6. zipWith
-- Implement the function zipWith that takes a function, and two lists,
-- and combines them in such a way that elements that are in the same positions
-- get the function applied to them.

addTwoNumber :: Int -> Int -> Int
addTwoNumber x y = x + y

prodTwoNumber :: Int -> Int -> Int
prodTwoNumber x y = x * y

niceTwoNumber :: Int -> Int -> Int
niceTwoNumber x y = x `mod` y

myZipWith :: (Int -> Int -> Int) -> [Int] -> [Int] -> [Int]
myZipWith f listA listB = [f x y | (x, y) <- zip listA listB]

-- 7. Collatz conjecture
-- Given a positive number greater than 1, return how many iterations it takes for that number
-- to fall down to "2" if we keep applying the Collatz equation on it.

collatz :: Int -> Int
collatz x
  | x <= 1    = error "The number must be greater than 1"
  | x == 2    = 0  -- No more steps when reaching 2
  | x `mod` 2 == 0 = 1 + collatz (x `div` 2)
  | otherwise = 1 + collatz (3 * x + 1)


-- 8. Good Lists
-- Given a list of lists, count how many of the sublists are good lists.
-- A list is good if it is empty or its 1st number is odd, 2nd is even,
-- 3rd is odd, 4th is even, and so on.

good :: [Int] -> Bool
good [] = True
good (x:xs) = odd x && checkEvenOdd xs
  where
    checkEvenOdd [] = True
    checkEvenOdd (y:zs) = even y && good zs

isGood :: [[Int]] -> Int
isGood list = length [x | x <- list, good x]

-- 9. Symmetrical lists
-- Given a list of lists of integers, write a function which returns
-- a list of symmetrical lists if the sum of the sublist is greater than 10.

symSumGreater10 :: [[Int]] -> [[Int]]
symSumGreater10 list = [x ++ reverse x | x <- list, sum x > 10]

-- 10. Elements in interval
-- Given a list of triple tuples consisting of two integer values and a list of integers (left, right, [Int]),
-- for every tuple return only the elements from the list which positions' are inside the interval [left..right].
-- Assume that the indexes are all valid.

elementInInterval :: [(Int, Int, [Int])] -> [[Int]]
elementInInterval list = [take (y - x + 1) (drop x z) | (x, y, z) <- list]

-- Main function to test all parts of the code
main :: IO ()
main = do
  -- Test Armstrong numbers
  print $ armstrong 153  -- True
  print $ armstrong 370  -- True
  print $ armstrong 0    -- True
  print $ armstrong 12   -- False

  -- Test Occurrences
  print $ occNum [1,1,1,1,2,3,2,5,6,2,2,2,5]  -- [4,4,4,4,5,1,5,2,1,5,5,5,2]
  print $ occNum [1..5]  -- [1,1,1,1,1]
  print $ occNum ([1..5] ++ [1..7])  -- [2,2,2,2,2,2,2,2,2,2,1,1]
  print $ occNum ([7..9] ++ [7..9] ++ [7..9])  -- [3,3,3,3,3,3,3,3,3]

  -- Test Gap2
  print $ gap2 [1,5,8]  -- [1,3,5,7,9]
  print $ gap2 [1,5,15]  -- [1,3,5,7,9,11,13,15]
  print $ gap2 []  -- []

  -- Test Not Palindrome
  print $ getRidPal [[1,2,1111],[151,22,3455]]  -- [[1,2],[3455]]
  print $ getRidPal [[1,222],[151,202,50505]]  -- [[1],[]]
  print $ getRidPal [[],[22]]  -- [[],[]]

  -- Test Not Primes
  print $ removeNotPrime [1..10]  -- [1,4,6,8,9,10]
  print $ removeNotPrime [13..20]  -- [14,15,16,18,20]
  print $ removeNotPrime [2,4,8,9,10,23]  -- [4,8,9,10]
  print $ removeNotPrime []  -- []

  -- Test zipWith
  print $ myZipWith addTwoNumber [1,2,3] [5,6,7]  -- [6,8,10]
  print $ myZipWith prodTwoNumber [1,2,3] [5,6,7]  -- [5,12,21]
  print $ myZipWith niceTwoNumber [5,6,7] [1,2,3]  -- [0,0,1]

  -- Test Collatz conjecture
  print $ collatz 10  -- 5
  print $ collatz 20000000  -- 145
  print $ collatz 5  -- 4

  -- Test Good Lists
  print $ isGood [[],[1,2,3,4],[8,3,4],[9],[3,4,4]]  -- 3
  print $ isGood [[1,2,3,4],[3,4,4],[3,42],[12,2,1,2]]  -- 2
  print $ isGood [[],[1,2,3,4],[],[8,3,4],[1],[2],[9],[3,4,4]]  -- 5
  print $ isGood []  -- 0

  -- Test Symmetrical lists
  print $ symSumGreater10 [[1,2,3],[3,4,5,6],[4,5,1,2]]  -- [[3,4,5,6,6,5,4,3],[4,5,1,2,2,1,5,4]]
  print $ symSumGreater10 []  -- []
  print $ symSumGreater10 [[1..10],[1,2]]  -- [[1,2,3,4,5,6,7,8,9,10,10,9,8,7,6,5,4,3,2,1]]

  -- Test Elements in interval
  print $ elementInInterval [(2,5,[1..10])]  -- [[3,4,5,6]]
  print $ elementInInterval [(5,6,[1..8]), (3,5,[4..9])]  -- [[6,7],[7,8,9]]
  print $ elementInInterval [(4,7,[1,2,3,4,5,6,7,8,9])]  -- [[5,6,7,8]]
