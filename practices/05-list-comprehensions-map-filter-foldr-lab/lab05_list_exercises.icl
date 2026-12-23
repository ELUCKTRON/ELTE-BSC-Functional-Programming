module lab05_list_exercises
import StdEnv

/*
  1. Add 2 to every odd number of a list, and subtract 2 from every even number.
*/

OddAddEvenSub :: [Int] -> [Int]
OddAddEvenSub list = [if (isEven x) (x-2) (x+2) \\ x <- list]
//OddAddEvenSub [] = []
//OddAddEvenSub [x:xs]
//| isEven x = [x - 2] ++ OddAddEvenSub xs
//= [x+2] ++ OddAddEvenSub xs
Start = OddAddEvenSub [1..5] // [3,0,5,2,7]

/**********************************************************************************************************/

/*
  2. Write a function that keeps the non-zero elements of a list and then multiply by 2 every element.
*/

nonZero :: [Int] -> [Int]
nonZero list = [x*2\\x<-list | x <> 0 ]
//Start = nonZero [1,2,3,0,5,0,6,0,0,0,0] // [2,4,6,10,12]

/**********************************************************************************************************/

/*
  3. Insert 0 at the middle of each sublist.
*/


midZero :: [[Int]] -> [[Int]]
midZero list = [insertAt ((length sublist)/2) 0 sublist \\ sublist<-list ]
//Start = midZero [[1..10], [1..11], [], [1], [1,2]] 
// [[1,2,3,4,5,0,6,7,8,9,10],[1,2,3,4,5,0,6,7,8,9,10,11],[0],[0,1],[1,0,2]]

/**********************************************************************************************************/

// 4. Extract the elements smaller than the head element of a list.

headSmaller :: [Int] -> [Int]
headSmaller list = [x\\ x<-list | x < hd list]

//Start = headSmaller [5,1,2,3,4,5,3,6,7,1,8] // [1,2,3,4,3,1]

/**********************************************************************************************************/

/*
 5. Eliminate the sublist whose length is longer or equal to 10.
*/

lessLonger :: [[Int]] -> [[Int]]
//lessLonger [] = []
//lessLonger [x:xs]
//| length x >= 10 = lessLonger xs
//= [x] ++ lessLonger xs

lessLonger list = [x\\x<-list | length x < 10 ]

//Start = lessLonger [[1..10], [1..11], [1..5], []] // [[1,2,3,4,5],[]]

/**********************************************************************************************************/

/*
  6. Compute the greatest common divisor in a recursive function.
*/  

gcdS :: Int Int -> Int
gcdS x y
| y == 0 = x
= gcdS y (x rem y)

//Start = gcdS 24 12 // 12

/**********************************************************************************************************/

/*
  7. Given a list of Ints, remove the element at the given position.
*/

remElemAt :: Int [Int] -> [Int]
remElemAt x list = take x list ++ drop (x+1) list

//Start = remElemAt 6 [1..7] // [1,2,3,4,5,6]
//Start = remElemAt 2 [1..7] // [1,2,4,5,6,7]
//Start = remElemAt 9 [1..7] // [1,2,3,4,5,6,7]

/**********************************************************************************************************/

/*
  8. Given a list of integers, find the minimum of a list (assume the list is not empty).

	[1,0,3,4,5]
	minimum [0,3,4,5]
	minimum [0,4,5]
	minimum [0,5]
	minimum [0]
	
	minimum2 [1,2,0,-1] -> min 1 (min 2 (min 0 (-1)))
	minimum2 [1,2,0,-1] -> min 1 (min 2 -1)
	minimum2 [1,2,0,-1] -> min 1 -1
	minimum2 [1,2,0,-1] -> -1

*/

minimum :: [Int] -> Int
minimum [x:xs] = mincheck xs x
where 
     mincheck [] a = a
     mincheck [x:xs] a
     | x < a = mincheck xs x
     = mincheck xs a
     

//Start = minList [1..5]

//Start = minimum [1..5] // 1
//Start = minimum [10,9,8,7,6] // 6
//Start = minimum [8,6,4,10,12] // 4

// finished later
minimum2 :: [Int] -> Int 
minimum2 [x] = x
minimum2 [x:xs] = min x (minimum2 xs)

//Start = minimum2 [1..5] // 1
//Start = minimum2 [10,9,8,7,6] // 6
//Start = minimum2 [8,6,4,10,12] // 4

// finished later
minimum3 :: [Int] -> Int 
minimum3 [x:xs] = foldr min x xs

//Start = minimum3 [1..5] // 1

/**********************************************************************************************************/

/*
  9. Collect the divisors of a number in a list.
*/

divisors :: Int -> [Int] 
divisors x = [y\\y<-[1..x] | x rem y == 0 ]
//Start = divisors 18 // [1,2,3,6,9,18]

/**********************************************************************************************************/

/*
  10. Write a function that checks if all of the elements in a list are even.
*/

allEven :: [Int] -> Bool
allEven list = and (map (isEven) list )

//Start = allEven [2,4,6]
//Start = allEven [1..9] // False
//Start = allEven [2,4..14] // True
//Start = allEven [] // True

/**********************************************************************************************************/

/*
  11. Write a function that checks if at least one of the elements in a list is even.
*/

is_one_Even :: [Int] -> Bool 
is_one_Even list = or (map (isEven) list)
//Start = is_one_Even [1,1,3] // False
//Start = is_one_Even [1..9] // True
//Start = is_one_Even [2,4..14] // True
//Start = is_one_Even [] // False

/**********************************************************************************************************/

/*
  12. Delete every second element from a list.
*/

del2 :: [Int] -> [ Int]
del2 list = [x\\(x,i)<-zip (list,[0..]) | i rem 2 == 0 ]



/*
del2 list = del list 0
where
      del [] _ = []
      del [x] counter = [x]
      del [x:xs] counter
      | counter rem 2 <> 0 = del xs (counter + 1) 
      = [x] ++ del xs (counter + 1)
 */
      
//Start = del2 [1..10] // [1,3,5,7,9]
//Start = del2 [1..11] // [1,3,5,7,9,11]

/**********************************************************************************************************/

/*
  13. Delete every third element of the sublists of a list.
*/
removethird :: [Int] -> [Int]
removethird list = [x\\ (x,i)<-zip (list,[1..]) | i rem 3 <> 0    ]

//Start = removethird [1..5]
del3  :: [[Int]] -> [[Int]]
del3 list = [ removethird x \\ x<-list ]

//Start = del3 [[1..5],[],[1..4],[1,5],[1],[1..3],[1..10]]
// [[1,2,4,5],[],[1,2,4],[1,5],[1],[1,2],[1,2,4,5,7,8,10]]

/**********************************************************************************************************/

/*
 14. Check if a list contains 2 equal elements one after the other
 (they can be anywhere in the list) and count such equalitites
  for [1,2,2,3,4,3,3,2,4,5,5,5] is 4 for [1 .. 5] is 0.
*/

twoCon :: [Int] -> Int
twoCon [] = 0
twoCon [first:rest] = checker rest first 0
 where 
       checker [] _ counter = counter
       checker [x:xs] y counter
       | x == y = checker xs x ( counter + 1 )
       = checker xs x counter
//Start = twoCon [1,2,2,3,4,3,3,2,4,5,5,5]
//Start = twoCon [1,2,2,2,3,4,3,3,2,4,5,5,5,5,5,5,5,5,5]

/**********************************************************************************************************/

//practice
/*
 15. Write a recursive function that computes the n-th multiple of an x plus 10 (n*x+10).
*/

// finished later
nMulti :: Int Int -> Int
nMulti 0 x = 10
nMulti n x = x + nMulti (n-1) x


//Start = nMulti 5 2 // 20

/**********************************************************************************************************/

/*
  16. Write a function for the square, the cube, and so on up to the n-th power of a number,
      so that increasing powers of a number are obtained in a list.
*/

sqCube :: Int Int -> [Int]
sqCube n x = [x ^ i \\ i<-[2..n]]

//Start = sqCube 5 2  // [4,8,16,32]

/**********************************************************************************************************/

/*
  17. Compute the triple of the negative elements of a list up to the first positive number.
*/

triple :: [Int] -> [Int]
triple list = [x*3\\x<-takeWhile((>) 0) list]


//Start = triple [-1,-3,-5,-5,2,-4,-5] // [-3, -9, -15, -15]

/**********************************************************************************************************/

/*
  18. Replicate n>0 times a list.
*/

rep :: Int [Int] -> [[Int]]
rep x list = [list\\i<-[1..x]]
/*
rep x list
| list == [] = []
| x ==0 = []
= [list] ++ rep (x-1) list
*/
//Start = rep 3 [1..5] // [[1,2,3,4,5],[1,2,3,4,5],[1,2,3,4,5]]

/**********************************************************************************************************/

/*
 19. Check if an element of a logical list is true.
*/

ifOneTrue :: [Bool] -> Bool
ifOneTrue list = or list

//Start = ifOneTrue [False, False, False] // False
//False || False || False || False

/**********************************************************************************************************/

/*
  20. Check if all elements of a logical list are true.
*/

ifAllTrue :: [Bool] -> Bool
ifAllTrue list = and list
//Start = ifAllTrue [True, False, True] // False
 //True && False && True  && True

/**********************************************************************************************************/
