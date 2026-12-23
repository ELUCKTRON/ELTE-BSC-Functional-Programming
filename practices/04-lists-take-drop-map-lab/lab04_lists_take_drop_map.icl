module lab04_lists_take_drop_map
import StdEnv

/*
	1. Cut a list in two parts at the middle. 
	E.g. cut [1..10] -> [[1,2,3,4,5],[6,7,8,9,10]]
	and for cut [1..11] the result is [[1,2,3,4,5],[6,7,8,9,10,11]].
*/

// take, drop
cut :: [Int] -> [[Int]]
cut list = [take ((length list)/2) list, drop ((length list)/2) list]

//Start = take 5 [2,3,4,5,6,7,7,8]
//Start = drop 5 [1,2,3,4,5,6,6,7]

//Start = cut [1..10] // [[1,2,3,4,5],[6,7,8,9,10]]
//Start = cut [1..11] // [[1,2,3,4,5],[6,7,8,9,10,11]]
//Start = cut [] // [[],[]]
//Start = cut [1] // [[],[1]]

/***********************************************************************************************/

/*
	2. write a function that keeps the integers of a list up to the first 0 encounterred 
	and then divides by 2 every element.
	Eg. [1, 2, -2, 3, 0, -4] -> 
		[0, 1, -1, 1]
	hints: use takeWhile then map
*/

untilZero :: [Int] -> [Int]
untilZero [] = []
untilZero [x:xs]
| x == 0 = []
= [x/2 : untilZero xs]

untilZero2 :: [Int] -> [Int]
untilZero2 list = map (\x = x/2) (takeWhile notzero list)

notzero :: Int -> Bool
notzero var = var <> 0

//Start = takeWhile notzero [1,2,-2,3,0,4]
//notzero 1
//notzero 2
//notzero -2
//notzero 3
//Start = takeWhile (\x = x <> 0) [1,2,-2,3,0,4]

//Start = untilZero2 [1, 2, -2, 3, 0, -4] // [0, 1, -1, 1]

/***********************************************************************************************/

/*
	3. write a function for the square of every element of a list and sublists
	[[1,2],[3,4,5,6],[7,8]]  -> [[1,4],[9,16,25,36],[49,64]]  
	hint: map in map
*/

listSq :: [Int] -> [Int]
listSq [] = []
listSq [x:xs] = [x^2 : listSq xs]

//Start = listSq [1,2,3,4]

sublistSq :: [[Int]] -> [[Int]]
sublistSq [] = []
sublistSq [list: lists] = [listSq list : sublistSq lists]

test :: [[Int]] -> [[Int]]
test list = map (\sublist -> map (\x = x^2)  sublist) list

//Start = test [[1,2],[3,4,5,6],[7,8]]


//Start = sublistSq [[1,2],[3,4,5,6],[7,8]] // [[1,4],[9,16,25,36],[49,64]]

/***********************************************************************************************/

/*
	4. Keep the first 2 and the last 2 elements of a list
	[1,2,3] -> impossible
*/

droptake2 :: [Int] -> [Int]
droptake2 list
| (length list < 4) = []
= (take 2 list) ++ (drop ((length list)-2) list)
					// LIST
//Start = droptake2 [1, 2, 3, 4, 5, 6, 7, 8, 9] // [1,2,8,9]
//Start = droptake2 [1, 2] // []

/***********************************************************************************************/

/*
	5. Delete the first and the last element of a list.
*/

del_firstlast :: [Int] -> [Int]
del_firstlast list
| (length list) < 2 = [] 
= init (tl list)
// del_firstlast [x:xs]

//Start = tl [2,3,4,5,6,7,8,9] // [3,4,5,6,7,8,9]
//Start = hd [2,3,4,5,6,7,8,9] // 2
//Start = init [2,3,4,5,6,7,8,9] // [2,3,4,5,6,7,8]
//Start = last [2,3,4,5,6,7,8,9] // 


//Start = del_firstlast [1..10] // [2,3,4,5,6,7,8,9]
//Start = del_firstlast [] // []
//Start = del_firstlast [1] // []

/***********************************************************************************************/

/*
	6. Rewrite flatten with ++
	 lc [[1, 2, 3], [3, 4], [5, 7, 8, 9]]
	      x         xs
	 [1, 2, 3] ++ lc [[3, 4], [5, 7, 8, 9]]
	 [1, 2, 3] ++ [3, 4] ++ lc [[5, 7, 8, 9]]
	 [1, 2, 3] ++ [3, 4] ++ [5, 7, 8, 9] ++ lc [] 
	 [1, 2, 3] ++ [3, 4] ++ [5, 7, 8, 9] ++ [] 
	 [1, 2, 3, 3, 4, 5, 7, 8, 9]
	 
	 
*/

lc :: [[Int]] -> [Int]
lc [] = []
lc [x:xs] = x ++ lc xs

//Start = flatten [[1, 2, 3], [3, 4], [5, 7, 8, 9]] // [1,2,3,3,4,5,7,8,9]
//Start = lc [[1, 2, 3], [3, 4], [5, 7, 8, 9]] // [1,2,3,3,4,5,7,8,9]

/***********************************************************************************************/

/*
	7. Keep the head of every sublist 
	e.g. [[1, 2, 3], [3, 4], [5, 7, 8, 9]] -> [1, 3, 5]
	
	 heads [[1, 2, 3], [3, 4], [5, 7, 8, 9]]
	         x          xs
	 [1 : heads [[3, 4], [5, 7, 8, 9]]]
	 [1 : [3 : heads [[5, 7, 8, 9]]]]
	 [1 : [3 : [5 : heads []]]]
	 [1 : [3 : [5 : []]]]
	 [1,3,5]

*/

heads :: [[Int]] -> [Int]
heads [] = []
heads [list: lists] = [ hd list : heads lists]

//Start = heads [[14, 2, 3], [38, 4], [52, 7, 8, 9]] // [14,38,52]

/***********************************************************************************************/

/*
	8. Keep the tails of every sublist eg.
	e.g. [[1, 2, 3], [3, 4], [5, 7, 8, 9]] -> [[2, 3], [4], [7, 8, 9]] 
*/

tails :: [[Int]] -> [[Int]]
tails [] = []
tails [list: lists] = [ tl list : tails lists]

//Start = tails [[1, 2, 3], [3, 4], [5, 7, 8, 9]] // [[2,3],[4],[7,8,9]]

/***********************************************************************************************/

/*
	9. Keep the last elements of the sublists of a list in one list (the sublists are not empty).
	[[1,2,3],[5,6],[1],[7,8,9,10]] -> [3,6,1,10]
*/

lasts :: [[Int]] -> [Int]
lasts [] = []
lasts [list : lists] = [ last list : lasts lists]

//Start = lasts [[1,2,3],[5,6],[1],[7,8,9,10]] // [3,6,1,10]

/***********************************************************************************************/

/*
	10. Insert 0 in front of every sublist of a list.
	eg. for [[1,2,3],[5,6],[],[7,8,9,10]] -> [[0,1,2,3],[0,5,6],[0],[0,7,8,9,10]]
*/
// ++
ins0 :: [[Int]] -> [[Int]]
ins0 [] = []
ins0 [list : lists] = [([0] ++ list) : ins0 lists]

ins01 :: [[Int]] -> [[Int]]
ins01 [] = []
ins01 [list: lists] = [[0:list]] ++ ins0 lists 

//Start = ins0 [[1,2,3],[5,6],[],[7,8,9,10]] // [[0,1,2,3],[0,5,6],[0],[0,7,8,9,10]]
//Start = ins01 [[1,2,3],[5,6],[],[7,8,9,10]] // [[0,1,2,3],[0,5,6],[0],[0,7,8,9,10]]


/***********************************************************************************************/

/*
	11. Delete the last element of each sublist of a list.
	E.g. for [[1,2,3],[5,6],[],[7,8,9,10]] the result is [[1,2],[5],[],[7,8,9]]
*/

dellast :: [[Int]] -> [[Int]]
dellast [] = []
dellast [list : lists] = [init list : dellast lists ] 
//Start = dellast [[1,2,3],[5,6],[],[7,8,9,10]] // [[1,2],[5],[],[7,8,9]]

lastdel :: [[Int]] -> [[Int]]
lastdel [] = []
//lastdel [list : lists] = [init list : lastdel lists]
lastdel [list : lists] = [init list] ++ lastdel lists


//Start = lastdel [[1,2,3],[5,6],[],[7,8,9,10]] // [[1,2],[5],[],[7,8,9]]

/***********************************************************************************************/

/*
	12. write a funtion with the patterns depending on the parameter:
	if the param is [] then is equal to 20, 
	if is a two element list starting with 4 then is 30
	if is a two element list ending with 5 then is 40, 
	in all other cases is 50, 
	the order of the patterns is important
*/

gp :: [Int] -> Int
gp [] = 20
gp [4,_] = 30
gp [_, 5] = 40
gp list = 50 

//Start = gp [4, 6] // 30
//Start = gp [4, 5] // 30
//Start = gp [1..10] // 50

/***********************************************************************************************/

/*
	13. check if a number is palindrom e.g.12321
	digits 12321 []
	digits 1232 [1:[]]
	digits 123 [2:[1:[]]]
	digits 12 [3:[2:[1:[]]]]
	digits 1  [2:[3:[2:[1:[]]]]]
	digits 0  [1:[2:[3:[2:[1:[]]]]]]
	digits 0 [1,2,3,2,1]
	[1,2,3,2,1]
*/
// [1,2,3,2,1]

//12345/10 = 1234
//12345 rem 10 = 5

// 3/10 = 0

intToList :: Int -> [Int]
intToList 0 = []
intToList var = [ var rem 10 : intToList (var/10) ]

//Start = intToList 12345 // [5,4,3,2,1]

pali :: Int -> Bool
pali var = (intToList var) == reverse (intToList var)

//Start = reverse [1,2,3,4,5]

//Start = pali 12321 // True
//Start = pali 12345 // False

/***********************************************************************************************/

/*
	14. filter the elements smaller than n, 
	e.g. n=3 [1,5,3,2,1,6,4,3,2,1] -> [1,2,1,2,1]
*/

filterN :: Int [Int] -> [Int]
filterN var [] = []
filterN var [x:xs]
| var <= x = filterN var xs
= [x : filterN var xs]

//Start = filterN 3 [1,5,3,2,1,6,4,3,2,1] // [1,2,1,2,1]

/***********************************************************************************************/

/*
	15. using notempty eliminate the empty lists: 
	[[1,2,3],[],[3,4,5],[2,2],[],[],[]] -> [[1,2,3], [3,4,5], [2,2]]
*/

notempty :: [Int] -> Bool
notempty x = not (x == [])

elimEmpty :: [[Int]] -> [[Int]]
elimEmpty list = filter notempty list

Start = elimEmpty [[1,2,3],[],[3,4,5],[2,2],[],[],[]] // [[1,2,3],[3,4,5],[2,2]]





