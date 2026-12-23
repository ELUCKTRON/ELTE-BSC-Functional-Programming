module lab06_tuples_and_generated_lists
import StdEnv

/*
 1. Compute the average of tuple elements using map.
*/

// finished later
tupleAverage ::  [(Int, Int)] -> [Real]
tupleAverage list = map (\(a,b) = toReal (a + b) / 2.0) list

//Start = tupleAverage [(1,11), (2,7), (3,10)]

/****************************************************************************************************************/

/*
 2. Create using an input list of tuples a new list of tuples like:
	 [(1,1), (2,6), (3,9)] -> [(1,1,2), (2,6,8), (3,9,12)] 
*/

// finished later
create :: [(Int, Int)] -> [(Int, Int, Int)]
create list = [ (a, b, a + b) \\ (a,b)<-list ]

//Start =  create [(1,1), (2,6), (3,9)]

// finished later
create2 :: [(Int, Int)] -> [(Int, Int, Int)]
create2 list = map (\(a,b) = (a, b, a + b)) list

//Start =  create2 [(1,1), (2,6), (3,9), (4,5), (7,8)]

// finished later
create3 :: [(Int, Int)] -> [(Int, Int, Int)]
create3 [] = []
create3 [(a,b):rest] = [(a, b, a + b) : create3 rest]

//Start =  create3 [(1,1), (2,6), (3,9), (4,5), (7,8)]

/****************************************************************************************************************/

/*
 3. Given a 2-D list of integer, transform each sublist into a tuple (the first, middle, last element).
*/

// finished later
extract3 :: [[Int]] -> [(Int, Int, Int)]
extract3 list = [ (hd x, x !! (length x / 2), last x) \\ x<-list | not (isEmpty x) ]

//Start = extract3 [[1..9], [2..6], [3..11], [1..10]] // [(1,5,9),(2,4,6),(3,7,11),(1,6,10)]
//Start = extract3 [] //[]

/****************************************************************************************************************/

/*
 4. Given a list of lists, transform it tuples of sublist such that two 
   	 continous sublists form pairs 
   	 (if there are odd number of sublist the last has as pair the empty list)
*/

// finished later
pairs :: [[Int]] -> [([Int],[Int])]
pairs [] = []
pairs [x] = [(x,[])]
pairs [x,y:rest] = [(x,y) : pairs rest]

//Start = pairs [[1,2,3], [5,6], [7,8,9,10], [11,3], [1..5]]
//Start = pairs [[1,2,3], [5,6], [7,8,9,10], [11,3]]

/**********************************************************************************************************/

/*
 5. Generate the 13, 10 times as list: [13,13,13,13,13,13,13,13,13,13]
*/

// finished later
l1 :: [Int]
l1 = [ 13 \\ x<-[1..10] ]

//Start = l1

/****************************************************************************************************************/

/*
 6. Generate the following list [(1,1),(1,2),(2,1),(2,2)]
*/

// finished later
l2 :: [(Int, Int)]
l2 = [ (x,y) \\ x<-[1..2], y<-[1..2] ]

//Start = l2

/****************************************************************************************************************/

/*
 7. Generate the list [(0,10),(1,9),…,(10,0)].
*/

// finished later
l16 :: [(Int, Int)]
l16 = [ (x, 10 - x) \\ x<-[0..10] ]

//Start = l16

/****************************************************************************************************************/

/*
 8. Generate the following list [(1,3),(1,2),(1,1),(2,3),(2,2),(2,1),(3,3),(3,2),(3,1)]
*/

// finished later
l3 :: [(Int, Int)]
l3 = [ (x,y) \\ x<-[1..3], y<-[3,2..1] ]

//Start = l3

/****************************************************************************************************************/

/*
 9. Construct the list [(1,'a'),(2,'b'),…(…,'z')], i.e. pair up numbers with abc letters.
*/

// finished later
l13 :: [(Int, Char)]
l13 = [ (x,y) \\ x<-[1..26] & y<-['a'..'z'] ]

//Start = l13

/****************************************************************************************************************/

/*
 10. Generate the list [1,2,2,3,3,3,4,4,4,4,...,10,..,10]
*/

// finished later
l5 :: [Int]
l5 = [ x \\ x<-[1..10], y<-[1..x] ]

//Start = l5

/****************************************************************************************************************/

/*
 11. Generate the list [[1],[2,2],[3,3,3],[4,4,4,4],...,[10,..,10]]
*/

// finished later
l6 :: [[Int]]
l6 = [ repeatn x x \\ x<-[1..10] ]

l62 :: [[Int]]
l62 = [ [ x \\ y<-[1..x] ] \\ x<-[1..10] ]

//Start = l6
//Start = l62

/****************************************************************************************************************/

/*
 12. Generate 100 even numbers using list comprehensions
*/

// finished later
l8 :: [Int]
l8 = [ 2 * x \\ x<-[1..100] ]

//Start = l8

/****************************************************************************************************************/

/*
 13. Generate the following list [4, 16, 36, 64, 100, 144, 196, 256, 324, 400]
*/

// finished later
l9 :: [Int]
l9 = [ x * x \\ x<-[2,4..20] ]

l92 :: [Int]
l92 = map (\x = x * x) (filter isEven [1..20])

//Start = l9
//Start = l92

/****************************************************************************************************************/

/*
 12. List “dominoes”: [(0,0),(0,1),(1,1),(0,2),(1,2),(2,2),...,(9,9)]
    Domino (1,0) is not in the list because it is already in it as (0,1).
*/

// finished later
l12 :: [(Int, Int)]
l12 = [ (x,y) \\ y<-[0..9], x<-[0..y] ]

//Start = l12

/****************************************************************************************************************/

/*
 14. Generate a list of length 10 whose elements are False, True, False, True, … (alternating)
*/

// finished later
l14 :: [Bool]
l14 = [ isEven x \\ x<-[1..10] ]

l142 :: [Bool]
l142 = take 10 (flatten (repeat [False,True]))

//Start = l14
//Start = l142

/****************************************************************************************************************/

/*
 15. Compute the sum of the list of tuples [(1,1), (2,2), (3,3)] -> (6,6)
*/

sumtup :: [(Int, Int)] -> (Int, Int)
sumtup list = f list (0,0)
 where 
      f [] (x,y) = (x,y)
      f [z:zs] (x,y) = f zs (fst z + x , snd z + y ) 
      
Start = sumtup [(1,1), (2,2), (3,3)]

/****************************************************************************************************************/

/*
 16. Make triple tuples like [(1,2,3),(4,5,6),(7,8,9),(10,11,12),(13,14,15)]
*/

// finished later
tripl :: [(Int, Int, Int)]
tripl = [ (x, x + 1, x + 2) \\ x<-[1,4..13] ]

//Start = tripl

/****************************************************************************************************************/

/*
 17. Form triple tuples of 3 lists selecting one element from each list.
    E.g. for ([1..10],[20..25],[35..47]) the result is 
    [(1,20,35),(2,21,36),(3,22,37),(4,23,38),(5,24,39),(6,25,40)]
*/

// finished later
tri :: ([Int],[Int],[Int]) -> [(Int, Int, Int)]
tri (list1,list2,list3) = [ (x,y,z) \\ x<-list1 & y<-list2 & z<-list3 ]

//Start = tri ([1..10],[20..25],[35..47])

/****************************************************************************************************************/

/*
 18. List the divisors of 90.
*/

// finished later
l11 :: [Int]
l11 = [ x \\ x<-[1..90] | 90 rem x == 0 ]

//Start = l11

/****************************************************************************************************************/

/*
 19. Is 123457 a prime number? A nr is prime if only 1 and the numebr divides it.
*/

// finished later
l15 :: Bool
l15 = [ x \\ x<-[1..123457] | 123457 rem x == 0 ] == [1,123457]

//Start = l15

/****************************************************************************************************************/

/*
 20. Generate 100 pythagoras numbers : [(3,4,5),(6,8,10),(5,12,13),(9,12,15),(8,15,17),(12,16,20)]
*/

// finished later
l7 :: [(Int, Int, Int)]
l7 = take 100 [ (a,b,c) \\ c<-[1..], b<-[1..c], a<-[1..b] | a*a + b*b == c*c ]

//Start = l7

/****************************************************************************************************************/

/*
 21. Generate a list that contains all (month, day) pairs in a 365-day 
*/

// finished later
l30 :: [(Int, Int)]
l30 = [ (month,day) \\ month<-[1..12] & days<-[31,28,31,30,31,30,31,31,30,31,30,31], day<-[1..days] ]

//Start = l30

/****************************************************************************************************************/

/*************************************************/
/*												 */
/*		       PRACTICE BY YOURSELF              */
/*												 */
/*************************************************/

/*
 22. Generate the list [(1,5),(2,6),(3,7),(4,8),(5,9),(6,10)]
*/

// finished later
l4 :: [(Int, Int)]
l4 = [ (x, x + 4) \\ x<-[1..6] ]

//Start = l4

/****************************************************************************************************************/

/*
 23.  generate the following list [(1,1),(2,2),(3,3),(4,4),(5,5)]
*/

// finished later
l18 :: [(Int, Int)]
l18 = [ (x,x) \\ x<-[1..5] ]

//Start = l18

/****************************************************************************************************************/

/*
 24. Generate 5 tuples like [(1,2),(2,3),(3,4),(4,5),(5,6)]
*/

// finished later
increase :: [(Int, Int)]
increase = [ (x, x + 1) \\ x<-[1..5] ]

//Start = increase

/****************************************************************************************************************/

/*
 25. generate [(1,2,3),(2,4,6),(3,6,9),(4,8,12),(5,10,15)] 
*/

// finished later
l19 :: [(Int, Int, Int)]
l19 = [ (x, 2 * x, 3 * x) \\ x<-[1..5] ]

//Start = l19

/****************************************************************************************************************/

/*
 26. List powers of 2 from 1 to 10.
	 hint: use x^y (x at power y)
*/

// finished later
l10 :: [Int]
l10 = [ 2 ^ x \\ x<-[1..10] ]

//Start = l10

/****************************************************************************************************************/

/*
 27. Generate a list that contains all (hour, minute) pairs in a day.
*/

// finished later
l17 :: [(Int, Int)]
l17 = [ (hour,minute) \\ hour<-[0..23], minute<-[0..59] ]

//Start = l17

/****************************************************************************************************************/

/*
 28. write a function duplicates which checks if there are neighbour duplicates in a list
*/

// finished later
duplic :: [Int] -> Bool
duplic [x,y:rest] = x == y || duplic [y:rest]
duplic _ = False

//Start = duplic [1, 1] // True
//Start = duplic [2] // False
//Start = duplic [1, 2, 3, 4, 5, 6, 7, 8, 9] // False
//Start = duplic [1, 0, 5, 0, 0, 6, 7, 5, 0, 0, 0, 8, 0, 5, 0, 0, 0] // True
//Start = duplic [1,2,3,4,4] // True

/****************************************************************************************************************/

/*
 29. write a function that removes neighbour duplicates in a list
*/

// finished later
duplicrem :: [Int] -> [Int] 
duplicrem [x,y:rest]
| x == y = duplicrem [y:rest]
= [x : duplicrem [y:rest]]
duplicrem list = list

//Start = duplicrem [1,1, 0, 5, 0, 0, 6, 0,0,0, 7, 5, 0, 0, 0, 0, 8, 0, 5, 0, 0, 0] 

/****************************************************************************************************************/

/*
 30. transform the sub-sub lists into one list of sublists
*/

// finished later
f :: [[[Int]]] -> [[Int]]
f list = flatten list

//Start = f [[[1,2,3], [3,4,5]], [[1,2,3], [3,4,5], [7,8,9]]] 
// result : [[1,2,3],[3,4,5],[1,2,3],[3,4,5],[7,8,9]]

