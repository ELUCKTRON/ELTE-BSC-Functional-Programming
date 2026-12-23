module pt8_tree_even_left_odd_right
import StdEnv

:: Tree a = Node a (Tree a) (Tree a) 
          | Leaf
          
/*
	Given a tree of integer and check if each node has even left child and odd right child.
					 10
				   /    \
				  2      3
				 / \    / \
				4   7  6   5
			   / \ / \/ \ / \
			  8   LL LL LL   1
			  
	That tree given returns TRUE because each node has even left child and odd right child.
			  
	Hint: you could write 2 extra functions for checking if a node is Even, and if a node is odd.
	
*/

treeOne = Node 10 (Node 2 (Node 4 (Node 8 Leaf Leaf) Leaf) (Node 7 Leaf Leaf)) (Node 3 (Node 6 Leaf Leaf) (Node 5 Leaf (Node 1 Leaf Leaf)))
treeTwo = Node 10 (Node 2 (Node 4 (Node 9 Leaf Leaf) Leaf) (Node 7 Leaf Leaf)) (Node 3 (Node 6 Leaf Leaf) (Node 5 Leaf (Node 1 Leaf Leaf))) 
treeThree = Node 10 (Node 2 (Node 4 (Node 8 Leaf Leaf) Leaf) (Node 7 Leaf Leaf)) (Node 3 (Node 6 Leaf Leaf) (Node 5 Leaf (Node 2 Leaf Leaf))) 



PT8:: (Tree a) -> Bool | isEven,isOdd a
PT8 Leaf = True
PT8 (Node x l r)
| isAEven l && isAOdd r = True && PT8 l && PT8 r
//|(value l) == 0 && (value r) <> 0  = True && PT8 l && PT8 r
= False


isAEven :: (Tree a) -> Bool | isEven a
isAEven Leaf = True
isAEven ( Node x l r ) = isEven x

isAOdd :: (Tree a) -> Bool | isOdd a
isAOdd Leaf = True
isAOdd ( Node x l r ) = isOdd x


//where 
//      value :: (Tree a) -> a
//      value Leaf = abort "empty tree"
//      value (Node y l r) = y
      
//isEven :: (Tree a) -> Bool
//isEven (Node x l r) = x rem 2 == 0     
//isOdd :: (Tree a) -> Bool
//isOdd (Node x l r) = x rem 2 <> 0      
      
//Start = PT8 treeOne		// True
//Start = PT8 treeTwo 	// False
Start = PT8 treeThree 	// False