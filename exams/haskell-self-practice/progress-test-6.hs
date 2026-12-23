-- PT6
-- Given a list of integers, return a list of tuples (integer, its divisor).
-- No need to consider negative numbers.
-- For example: [15, 12]
-- Divisors of 15 are 1, 3, 5 -> (15,1), (15,3), (15,5)
-- Divisors of 12 are 1, 2, 3, 4, 6 -> (12,1), (12,2), (12,3), (12,4), (12,6)
-- The result is: [(15,1),(15,3),(15,5),(12,1),(12,2),(12,3),(12,4),(12,6)]

-- Function to find divisors of a given integer
divisors :: Int -> [Int]
divisors x = [a | a <- [1..(x-1)], x `mod` a == 0]

-- Function to generate list of tuples (integer, its divisor) for each element in the list
pt6 :: [Int] -> [(Int, Int)]
pt6 list = [(x, y) | x <- list, y <- divisors x]

-- Main function to test the code
main :: IO ()
main = do
    -- Testing PT6
    print $ pt6 [15, 12]        -- Expected: [(15,1),(15,3),(15,5),(12,1),(12,2),(12,3),(12,4),(12,6)]
    print $ pt6 [10, 8]         -- Expected: [(10,1),(10,2),(10,5),(8,1),(8,2),(8,4)]
    print $ pt6 []              -- Expected: []
    print $ pt6 [6, 20, 18]     -- Expected: [(6,1),(6,2),(6,3),(20,1),(20,2),(20,4),(20,5),(20,10),(18,1),(18,2),(18,3),(18,6),(18,9)]
