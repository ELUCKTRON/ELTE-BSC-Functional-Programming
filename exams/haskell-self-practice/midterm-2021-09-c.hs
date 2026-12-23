-- 1. Parasitic Number
parasitic :: Int -> Int -> Bool
parasitic x y = show (x * y) == last digits : init digits
  where
    digits = show x

-- 2. Double Ones
doubleOne :: [Int] -> [Int]
doubleOne list = [x | x <- list, (sum [1 | y <- show x, y == '1']) >= 2]

-- 3. Multiples
multiple :: Int -> [Int]
multiple var = [var * x | x <- [2..var]]

-- 4. List difference
difference :: [[Int]] -> [[Int]] -> [[Int]]
difference listA listB = [[z | z <- x, not (elem z y)] | (x, y) <- zip listA listB]

-- 5. Replace middle
repMid :: [[Int]] -> Int -> [[Int]]
repMid list x = [take (length y `div` 2) y ++ [x] ++ drop (length y `div` 2 + 1) y | y <- list]

-- 6. Primes7
isPrime :: Int -> Bool
isPrime x = all (\y -> x `mod` y /= 0) [2..(x - 1)]

primes7 :: [Int] -> [Int]
primes7 list = [z | z <- list, isPrime z && z `mod` 10 == 7]

-- 7. Property check
holdsTrue :: [(Int, Int)] -> Bool
holdsTrue [] = False
holdsTrue list = all (\(x, y) -> even x && odd y) list

-- 8. Super Digit
superDigit :: Int -> Int
superDigit x
    | x < 10 = x
    | otherwise = superDigit (sum (map (\y -> read [y]) (show x)))

superDigitList :: [Int] -> [Int]
superDigitList list = [superDigit x | x <- list]

-- 9. Powers
infpo :: Int -> [Int]
infpo x = [x ^ y | y <- [0..]]

powersList :: [Int] -> Int -> [Int]
powersList list var = [x | x <- list, x `elem` take (length list) (infpo var)]

-- 10. Twin primes
isPrime2 :: Int -> Bool
isPrime2 x = all (\y -> x `mod` y /= 0) [2..(x - 1)]

primesInRange :: Int -> Int -> [Int]
primesInRange var1 var2 = [x | x <- [var1..var2], isPrime2 x]

checker5 :: [Int] -> [(Int, Int)]
checker5 [] = []
checker5 [x] = []
checker5 (x:y:xs)
    | y - x == 2 = (x, y) : checker5 (y:xs)
    | otherwise = checker5 (y:xs)

twinPrimes :: Int -> Int -> Int
twinPrimes x y = length (checker5 (primesInRange x y))

-- Main function to run example test cases
main :: IO ()
main = do
    -- 1. Parasitic Number
    print $ parasitic 102564 4  -- True
    print $ parasitic 142857 5  -- True
    print $ parasitic 714285 8  -- False
    print $ parasitic 105263157894736842 2  -- True

    -- 2. Double Ones
    print $ doubleOne [1,2,21,121,11,234131,111111,123,0,334]  -- [121,11,234131,111111]
    print $ doubleOne [12,1,11,33]  -- [11]
    print $ doubleOne [11,111,21]  -- [11,111]
    print $ doubleOne []  -- []
    print $ doubleOne [21,3,1]  -- []

    -- 3. Multiples
    print $ multiple 5  -- [10,15,20,25]
    print $ multiple 2  -- [2]
    print $ multiple 1  -- []

    -- 4. List difference
    print $ difference [[1..5]] [[4..7]]  -- [[1,2,3]]
    print $ difference [[1..10], [10..15], [1..4]] [[1..10], [11..20], [5]]  -- [[],[10],[1,2,3,4]]
    print $ difference [] []  -- []

    -- 5. Replace middle
    print $ repMid [[1,2,3],[1..4]] 10  -- [[1,10,3],[1,2,10,4]]
    print $ repMid [[1..6], [9,8..1], [(-1),(-2)..(-10)]] 5  -- [[1,2,3,5,5,6],[9,8,7,6,5,4,3,2,1],[-1,-2,-3,-4,-5,5,-7,-8,-9,-10]]
    print $ repMid [[1,3],[]] 5  -- [[1,5],[5]]

    -- 6. Primes7
    print $ primes7 [1..10]  -- [7]
    print $ primes7 [1..100]  -- [7,17,37,47,67,97]
    print $ primes7 [1..6]  -- []

    -- 7. Property check
    print $ holdsTrue [(2,1),(2,3),(4,1)]  -- True
    print $ holdsTrue [(1,3),(2,3),(3,4)]  -- False
    print $ holdsTrue []  -- False

    -- 8. Super Digit
    print $ superDigitList [148148148, 9875]  -- [3,2]
    print $ superDigitList [884555, 456, 2351, 21587, 88]  -- [8,6,2,5,7]
    print $ superDigitList []  -- []

    -- 9. Powers
    print $ powersList [2,4,8,16,32,33,55] 2  -- [2,4,8,16,32]
    print $ powersList [] 3  -- []
    print $ powersList [1..10] 3  -- [1,3,9]
    print $ powersList [-1,-2,4,8] 4  -- [4]

    -- 10. Twin primes
    print $ twinPrimes 1 50  -- 6
    print $ twinPrimes 1 1000  -- 35
    print $ twinPrimes 0 2  -- 0
    print $ twinPrimes 0 (-5)  -- 0
