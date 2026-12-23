-- PT1
-- Given an integer and a boolean, return a string "YES" or "NO".
-- If the given integer is divisible by 2 or the given boolean is False,
-- then return "YES". In other cases, return "NO".
yesno :: Int -> Bool -> String
yesno var1 var2
    | var1 `mod` 2 == 0 = "YES"
    | not var2 = "YES"
    | otherwise = "NO"

-- PT2
-- Given a natural number, n, find the summation of the odd numbers in 0..n.
oddSummation :: Int -> Int
oddSummation var
    | var < 1 = 0
    | var `mod` 2 == 0 = oddSummation (var - 1)
    | otherwise = var + oddSummation (var - 1)

-- Main function to test both PT1 and PT2
main :: IO ()
main = do
    -- Testing PT1: yesno function
    putStrLn $ "yesno 4 True: " ++ yesno 4 True   -- Expected "YES"
    putStrLn $ "yesno 4 False: " ++ yesno 4 False -- Expected "YES"
    putStrLn $ "yesno 5 False: " ++ yesno 5 False -- Expected "YES"
    putStrLn $ "yesno 5 True: " ++ yesno 5 True   -- Expected "NO"

    -- Testing PT2: oddSummation function
    putStrLn $ "oddSummation 10: " ++ show (oddSummation 10) -- Expected 25
    putStrLn $ "oddSummation 19: " ++ show (oddSummation 19) -- Expected 100
    putStrLn $ "oddSummation 0: " ++ show (oddSummation 0)   -- Expected 0
    putStrLn $ "oddSummation 12: " ++ show (oddSummation 12) -- Expected 36
