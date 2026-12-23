module lab09_binary_trees
import StdEnv

// Binary tree: https://www.geeksforgeeks.org/binary-tree-data-structure/
// Binary search tree: https://www.geeksforgeeks.org/tag/binary-tree/

// Examples
:: Tree a = Node a (Tree a) (Tree a) 
          | Leaf

// Tree1 see link: http://graphonline.ru/en/?graph=RDODcKkbEjpzIbIh
Tree1 :: Tree Int
Tree1 = Node 7 Leaf Leaf

// Tree2 see link: http://graphonline.ru/en/?graph=apYgfCbqYeaQRHNL
Tree2 :: Tree Int
Tree2 = Node 0 (Node 1 (Node 3 Leaf Leaf) (Node 4 Leaf Leaf))  (Node 2 (Node 5 Leaf Leaf) (Node 6 Leaf Leaf)) 
//Start = Tree2

// Tree3 see link: http://graphonline.ru/en/?graph=YMMkGtZycajcoXEU
Tree3 :: Tree Int
Tree3 = Node 0 (Node 1 (Node 3 Leaf (Node 8 Leaf Leaf)) Leaf)  (Node 2 Leaf Leaf)


/*
 1. Given a tree, find the number of its nodes (non leaves).

	=1 + sizeT (Node 1 (Node 3 Leaf Leaf) (Node 4 Leaf Leaf)) 
   		+ sizeT (Node 2 (Node 5 Leaf Leaf) (Node 6 Leaf Leaf))
	=1 + 1 + sizeT (Node 3 Leaf Leaf) + sizeT (Node 4 Leaf Leaf)
   		+ 1 + sizeT (Node 5 Leaf Leaf) + sizeT (Node 6 Leaf Leaf)
	=1 + 1 + (1 + sizeT Leaf + sizeT Leaf) + (1 + sizeT Leaf + sizeT Leaf)
   		+ 1 + (1 + sizeT Leaf + sizeT Leaf) + (1 + sizeT Leaf + sizeT Leaf)
	=1 + 1 + (1+0+0) + (1+0+0)
   		+ 1 + (1+0+0) + (1+0+0)
	=7
*/

sizeT :: (Tree a) -> Int
sizeT Leaf = 0
sizeT (Node x l r) = 1 + ( sizeT l ) + ( sizeT r )

//Start = sizeT Tree1
//Start = sizeT Tree2
//Start = sizeT Tree3

/**************************************************************************************/

/*
 2. Given a tree, find its depth.
*/
depth :: (Tree a) -> Int
depth Leaf = 0
depth (Node x l r) = 1 + max ( depth l )( depth r )

Start = depth Tree1 // 1
//Start = depth Tree2 // 3
//Start = depth Tree3 // 4

/**************************************************************************************/

/*
 3. Given a tree with key of type Int, find the sum of its nodes (leaf is 0)
*/

sumT :: (Tree Int)->Int
sumT Leaf = 0
sumT (Node x left right ) = x + sumT left + sumT right

//Start = sumT Tree1
//Start = sumT Tree2
//Start = sumT Tree3

/**************************************************************************************/

/*
 3. Tree traversal (different ways of converting a given tree into a list):
 	Create a tree and write the elements of it in 3 ways: 
	inorder, preorder, postorder
*/

atree1 :: Tree Int
atree1 = Node 2 (Node 1 Leaf Leaf) (Node 3 Leaf Leaf)
//Start = atree1

atree2 :: Tree Int
atree2 = Node 4 (Node 2 (Node 1 Leaf Leaf) (Node 3 Leaf Leaf)) Leaf
//Start = atree2


// a. Inorder: Left, Root, Right
inorder :: (Tree a) -> [a] 
inorder Leaf = []
inorder (Node x l r ) = inorder l ++ [x] ++ inorder r

//Start = inorder atree1
// inorder: []++[1]++[]++[2]++[]++[3]++[] = [1,2,3]
//Start = inorder atree2
// inorder: []++[1]++[]++[2]++[]++[3]++[]++[4]++[] = [1,2,3,4]
//Start = inorder Tree3


// b. Preorder: Root, Left, Right
preorder :: (Tree a) -> [a] 
preorder Leaf = []
preorder (Node x l r ) = [x] ++ preorder l ++ preorder r

//Start = preorder atree1
// preorder: [2]++[1]++[]++[]++[3]++[]++[] = [2,1,3]
//Start = preorder Tree2


// c. Postorder: Left, Right, Root
postorder :: (Tree a) -> [a] 
postorder Leaf = []
postorder (Node x l r ) =  postorder l ++ postorder r ++ [x]

//Start = postorder atree1
// postorder: []++[]++[1]++[]++[]++[3]++[2] = [1,3,2]
//Start = postorder Tree2

/**************************************************************************************/

/*
 4. Given a (Tree Int), and a list of integers.
	Check if every element from the list is in the tree.
*/

isAllIn :: (Tree Int) [Int] -> Bool
isAllIn tree list = and [ isMember x (inorder tree) \\ x<-list ]



//isAllIn Leaf _ = True
//isAllIn ( Node y l r ) [x:xs]
//| y == x = True && isAllIn l xs && isAllIn r xs
//= False && isAllIn l xs && isAllIn r xs 

//Start = isAllIn Tree2 [1..4] // True
//Start = isAllIn Tree2 [1..10]// False
//Start = isAllIn Tree3 [1..10] // False

/**************************************************************************************/

/*
 5. Given a (Tree Int) and an integer, 
	write a function which counts how many times
	the given number occurs in the tree.
*/
Tree3fiveTimes :: Tree Int
Tree3fiveTimes = Node 3 (Node 3 Leaf (Node 3 Leaf (Node 2 Leaf Leaf))) (Node 3 (Node 3 Leaf Leaf) (Node 7 Leaf Leaf))
//Start = Tree3fiveTimes 

countA :: (Tree Int) Int-> Int
countA Leaf _ = 0
countA (Node x l r ) n
| x == n = 1 + countA l n + countA r n
= countA l n + countA r n

//Start = countA Tree3fiveTimes 3 // 5
//Start = countA Tree2 (-10) // 0

/**************************************************************************************/

/*
 6. Given a (Tree Int), write a function which gives back a list of triple tuples,
	where each tuple contains the value of the node, the left and the rigth child 
	of only the odd numbers from the tree in preorder traversal
	Leaf is considered to have value of -1.
*/

family :: (Tree Int) -> [(Int,Int,Int)]
family Leaf = []
family (Node x l r)
| x rem 2 <> 0 = [(x,value l,value r)] ++ family l ++ family r
= family l ++ family r

where 
      value Leaf = -1
      value (Node y l r) = y
     



family2 :: (Tree Int) -> [Int]
family2 Leaf = []
family2 (Node x l r)
| x rem 2 == 0 = family2 l ++  family2 r
= [x] ++ family2 l ++  family2 r

//Start = family2 Tree2 
//Start = family Tree2 // [(1,3,4),(3,-1,-1),(5,-1,-1)]
//Start = family Tree3 // [(1,3,-1),(3,-1,8)]

/**************************************************************************************/

/*
 7. Given a (Tree Int) and an integer, 
 	write a function which searches the value in the tree. 
*/

searchT :: (Tree Int) Int -> Bool
searchT Leaf n = False
searchT (Node x l r ) n
| x == n = True
= searchT l n || searchT r n

//Start = searchT Tree2 10 // False
//Start = searchT Tree2 1 // True
