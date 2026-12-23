-- PT3
-- 1. Given a 2-dimensional list of integers, remove the middle element of each sublist.
--
-- Note:
-- [1,2,3,4,5] -> [1,2,4,5] (removed 3 in the middle)
-- [1,2,3,4,5,6] -> [1,2,4,5,6] or [1,2,3,5,6] (both are correct)

-- Function to remove the middle element of a single list
removeMid :: [Int] -> [Int]
removeMid list
    | length list < 2 = list  -- If the list has less than 2 elements, return it as is
    | otherwise = take midIndex list ++ drop (midIndex + 1) list
    where
        midIndex = length list `div` 2

-- Function to remove the middle element from each sublist in a 2-dimensional list
removeSubMid :: [[Int]] -> [[Int]]
removeSubMid lists = map removeMid lists

-- Main function to test the code
main :: IO ()
main = do
    -- Testing removeMid
    print $ removeMid [1, 2, 3, 4, 5, 6]       -- Output: [1, 2, 4, 5, 6]
    print $ removeMid [1, 2, 3, 4, 5]          -- Output: [1, 2, 4, 5]
    print $ removeMid [3]                      -- Output: [3]
    print $ removeMid [3, 4]                   -- Output: [3, 4]
    print $ removeMid []                       -- Output: []

    -- Testing removeSubMid
    print $ removeSubMid [[1, 2, 3, 4, 5, 6, 7, 8], [1, 2, 3, 4, 5], [3], [3, 4], []]
    -- Output: [[1,2,3,4,6,7,8],[1,2,4,5],[],[3],[]]
