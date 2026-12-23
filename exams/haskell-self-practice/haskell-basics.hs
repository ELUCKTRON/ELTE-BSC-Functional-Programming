-- 1. Basic Syntax: Hello, World!
-- main :: IO ()
-- main = do
--     let myList = [1, 2, 3, 4, 5]
--     print (myList)

-- main = putStrLn "Hello, World!"

-- 2. Variables and Basic Types
-- x :: Int
-- x = 5

-- y :: Double
-- y = 3.14

-- name :: String
-- name = "Haskell"

-- 3. Basic Arithmetic and Boolean Operations
-- sumResult = 2 + 3
-- productResult = 4 * 5
-- isEqual = 5 == 5
-- isGreater = 10 > 3

-- 4. Simple Functions
-- add :: Int -> Int -> Int
-- add a b = a + b

-- 5. Function Composition
-- square :: Int -> Int
-- square x = x * x

-- quadruple :: Int -> Int
-- quadruple x = (square . square) x

-- 6. Anonymous Functions (Lambda)
-- squareList = filter (\x -> x `mod` 2 == 0) [1, 2, 3, 4]
-- main=print(squareList)

-- 7. List Comprehensions
-- evenNumbers = [x  | x <- [1..10] , y <-[1..5] , odd x ]



-- 8. Pattern Matching in Functions
-- factorial :: Int -> Int
-- factorial 0 = 1
-- factorial n = n * factorial (n - 1)


-- 9. Guards
-- max' :: Int -> Int -> Int
-- max' a b
--   | a > b     = a
--   | otherwise = b

-- 10. Recursion
-- sumList :: [Int] -> Int
-- sumList [] = 0
-- sumList (x:xs) = x + sumList xs

-- word :: String
-- word = "helloooo"

-- spliter :: String -> [Char]
-- spliter list = [x | x <- list, length (filter ( == x ) list ) > 2]


-- main :: IO ()
-- main = print (spliter word)


greaterthanfive :: [Int] -> Int
greaterthanfive [] = -1
greaterthanfive (x:xs)
    | x > 5 = x
    | otherwise = greaterthanfive xs

main :: IO ()
main = print (greaterthanfive [1,2,3,5,6,8])




-- -- Function to find characters repeated more than 3 times
-- spliter :: String -> [Char]
-- spliter str =  [x | x <- str, length (filter (== x) str) > 2]


-- map () []
-- filter () []
-- flatten
-- foldl
-- foldr

-- 11. Higher-Order Functions: map, filter, foldr
-- squares = map (^2) [1, 2, 3, 4]
-- evenNumbers' = filter even [1..10]
-- sumOfSquares = foldr (\x acc -> x^2 + acc) 0 [1, 2, 3, 4]

-- 12. Currying
-- multiply :: Int -> (Int -> Int)
-- multiply x y = x * y

-- double = multiply 2

-- 13. Custom Data Types
-- data Shape = Circle Float | Rectangle Float Float

-- area :: Shape -> Float
-- area (Circle r) = pi * r^2
-- area (Rectangle l w) = l * w

-- 14. Creating Type Class Instances
-- data Person = Person { name :: String, age :: Int }

-- instance Show Person where
--   show (Person name age) = name ++ " is " ++ show age ++ " years old."

-- 15. Basic IO
-- main :: IO ()
-- main = do
--   putStrLn "What's your name?"
--   name <- getLine
--   putStrLn ("Hello, " ++ name)

-- 16. Maybe Monad
-- safeDivide :: Double -> Double -> Maybe Double
-- safeDivide _ 0 = Nothing
-- safeDivide a b = Just (a / b)

-- 17. do Notation with Maybe
-- sumMaybe :: Maybe Int -> Maybe Int -> Maybe Int
-- sumMaybe mx my = do
--   x <- mx
--   y <- my
--   return (x + y)

-- 18. Functors and Applicatives
-- addOneToMaybe :: Maybe Int -> Maybe Int
-- addOneToMaybe = fmap (+1)

-- addMaybe :: Maybe Int -> Maybe Int -> Maybe Int
-- addMaybe = liftA2 (+)

-- 19. Custom Monads
-- data Result a = Success a | Error String

-- instance Monad Result where
--   return = Success
--   (Success x) >>= f = f x
--   (Error msg) >>= _ = Error msg

-- 20. Lenses (Advanced Data Access)
-- {-# LANGUAGE TemplateHaskell #-}

-- import Control.Lens

-- data PersonL = PersonL { _name :: String, _age :: Int }
-- makeLenses ''PersonL

-- john = PersonL "John Doe" 25
-- olderJohn = john & age +~ 1

-- 21. Binary Tree Data Structure
-- data Tree a = Empty | Node a (Tree a) (Tree a) deriving (Show, Eq)

-- insert :: (Ord a) => a -> Tree a -> Tree a
-- insert x Empty = Node x Empty Empty
-- insert x (Node a left right)
--     | x == a = Node a left right  -- No duplicates in this simple implementation
--     | x < a  = Node a (insert x left) right
--     | x > a  = Node a left (insert x right)

-- inorder :: Tree a -> [a]
-- inorder Empty = []
-- inorder (Node a left right) = inorder left ++ [a] ++ inorder right

-- Testing Code: Uncomment the lines below to test each function/feature

-- main = do
    -- 1. Test Hello, World!
    -- putStrLn "Hello, World!"

    -- 2. Test Variables
    -- print x
    -- print y
    -- print name

    -- 3. Test Basic Arithmetic and Boolean Operations
    -- print sumResult
    -- print productResult
    -- print isEqual
    -- print isGreater

    -- 4. Test Simple Functions
    -- print (add 3 5)

    -- 5. Test Function Composition
    -- print (square 4)
    -- print (quadruple 2)

    -- 6. Test Anonymous Functions
    -- print squareList

    -- 7. Test List Comprehensions
    -- print evenNumbers

    -- 8. Test Pattern Matching
    -- print (factorial 5)

    -- 9. Test Guards
    -- print (max' 7 3)

    -- 10. Test Recursion
    -- print (sumList [1, 2, 3, 4, 5])

    -- 11. Test Higher-Order Functions
    -- print squares
    -- print evenNumbers'
    -- print sumOfSquares

    -- 12. Test Currying
    -- print (multiply 3 4)
    -- print (double 5)

    -- 13. Test Custom Data Types
    -- let shape1 = Circle 5.0
    -- let shape2 = Rectangle 4.0 6.0
    -- print (area shape1)
    -- print (area shape2)

    -- 14. Test Type Class Instances
    -- let person = Person "Alice" 30
    -- print person

    -- 15. Test Basic IO
    -- putStrLn "What's your name?"
    -- name <- getLine
    -- putStrLn ("Hello, " ++ name)

    -- 16. Test Maybe Monad
    -- print (safeDivide 10 2)
    -- print (safeDivide 10 0)

    -- 17. Test do Notation with Maybe
    -- print (sumMaybe (Just 5) (Just 3))
    -- print (sumMaybe (Just 5) Nothing)

    -- 18. Test Functors and Applicatives
    -- print (addOneToMaybe (Just 10))
    -- print (addMaybe (Just 5) (Just 7))

    -- 19. Test Custom Monads (Note: Needs more implementation to work properly)

    -- 20. Test Lenses
    -- print john
    -- print olderJohn

    -- 21. Test Binary Tree
    -- let tree = foldr insert Empty [5, 3, 7, 1, 4, 6, 8]
    -- print (inorder tree)



--------------------------------------------------------------------------------
-- Demonstrating various methods on lists

-- Example list
numbers :: [Int]
numbers = [1, 2, 3, 4, 5]

-- 1. Using `map` to square each element in the list
squaredNumbers :: [Int]
squaredNumbers = map (\x -> x * x) numbers
-- Result: [1, 4, 9, 16, 25]

-- 2. Using `filter` to select only even numbers
evenNumbers :: [Int]
evenNumbers = filter (\x -> x `mod` 2 == 0) numbers
-- Result: [2, 4]

-- 3. Using `concat` (flatten) to combine nested lists into a single list
nestedLists :: [[Int]]
nestedLists = [[1, 2], [3, 4], [5]]

flattenedList :: [Int]
flattenedList = concat nestedLists
-- Result: [1, 2, 3, 4, 5]

-- 4. Using `foldr` (reduce) to sum all elements in the list
sumOfNumbers :: Int
sumOfNumbers = foldl (+) 0 numbers

-- Result: 15

-- 5. Using `foldl` (reduce) to multiply all elements in the list
productOfNumbers :: Int
productOfNumbers = foldl (*) 1 numbers
-- Result: 120

-- Main function to print all results
--main :: IO ()
--main = do
    -- putStrLn "Original list:"
    -- print numbers

    -- putStrLn "Squared numbers (map):"
    -- print squaredNumbers

    -- putStrLn "Even numbers (filter):"
    -- print evenNumbers

    -- putStrLn "Flattened list (concat):"
    -- print flattenedList

    -- putStrLn "Sum of numbers (foldr):"
    -- print sumOfNumbers

    -- putStrLn "Product of numbers (foldl):"
    -- print productOfNumbers
