-- Define a binary tree data structure
data Tree a = Node a (Tree a) (Tree a)
            | Leaf
            deriving (Show)

-- Example trees for testing
treeOne :: Tree Int
treeOne = Node 10 (Node 2 (Node 4 (Node 8 Leaf Leaf) Leaf) (Node 7 Leaf Leaf)) (Node 3 (Node 6 Leaf Leaf) (Node 5 Leaf (Node 1 Leaf Leaf)))

treeTwo :: Tree Int
treeTwo = Node 10 (Node 2 (Node 4 (Node 9 Leaf Leaf) Leaf) (Node 7 Leaf Leaf)) (Node 3 (Node 6 Leaf Leaf) (Node 5 Leaf (Node 1 Leaf Leaf)))

treeThree :: Tree Int
treeThree = Node 10 (Node 2 (Node 4 (Node 8 Leaf Leaf) Leaf) (Node 7 Leaf Leaf)) (Node 3 (Node 6 Leaf Leaf) (Node 5 Leaf (Node 2 Leaf Leaf)))

-- Function to check if the tree satisfies the condition: each node has an even left child and an odd right child
pt8 :: Tree Int -> Bool
pt8 Leaf = True
pt8 (Node _ l r) = isEvenTree l && isOddTree r && pt8 l && pt8 r

-- Helper function to check if a tree node is even
isEvenTree :: Tree Int -> Bool
isEvenTree Leaf = True
isEvenTree (Node x _ _) = x `mod` 2 == 0

-- Helper function to check if a tree node is odd
isOddTree :: Tree Int -> Bool
isOddTree Leaf = True
isOddTree (Node x _ _) = x `mod` 2 /= 0

-- Main function to test the code
main :: IO ()
main = do
    -- Testing PT8 with the given trees
    print $ pt8 treeOne    -- Expected Output: True
    print $ pt8 treeTwo    -- Expected Output: False
    print $ pt8 treeThree  -- Expected Output: False
