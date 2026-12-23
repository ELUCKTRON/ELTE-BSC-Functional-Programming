module hw3_split_list_and_sublist_averages
import StdEnv

/*
	Given the list of integer, listA and another list of integer, listB.
	Please split the listA into 2-D list according to the elements of listB.
	
	listA = [1,2,3,4,5,6,7,8,9]; listB = [3,2,4]
	Result = [[1,2,3],[4,5],[6,7,8,9]]
	
	The input is guaranteed that 
	the summation of the listB is always equal to the length of the listA.
*/


splitList :: [Int] [Int] -> [[Int]]
splitList [] [] = []

splitList listA listB = [ take (hd listB ) listA : splitList (drop (hd listB) listA ) (tl listB) ]

//Start = tl [3,2,4]
//Start = splitList [1..9] [3,2,4] // [[1,2,3],[4,5],[6,7,8,9]]
//Start = splitList [1..10] [0,5,0,5] // [[],[1,2,3,4,5],[],[6,7,8,9,10]]
//Start = splitList [] [0,0] // [[],[]]
//Start = splitList [] [] // []

/***********************************************************************************/

/*
	Given the 2-D list of integer,
	remove all the sublist which contain a negative number/s and 
	return the list of average of each sublist.
	Example:
	[[8,4,3],[9,0,-2],[0,1,9]] -> [[8,4,3],[0,1,9]] (removed sublist which contains negative number)
					    result -> [5,3] (average of the sublist)
*/

 

eliminateNegative :: [[Int]] -> [[Int]]
eliminateNegative list = [sublist \\ sublist <- list | not ( any (\x = x<0 ) sublist)  ] 

internalEliminateAvg :: [Int] -> Int
internalEliminateAvg [] = 0
internalEliminateAvg ls = (foldr (+) 0 ls) / (length ls)


eliminateAvg :: [[Int]] -> [Int]
eliminateAvg list = map internalEliminateAvg ( eliminateNegative list )

//where
//	internalEliminateAvg :: [Int] -> Int
//	internalEliminateAvg [] = 0
//	internalEliminateAvg ls = (foldr (+) 0 ls) / (length ls)


//let <definitions> in <expr>
//<expr> where <definitions>


//Start = 10 / toReal (0)

//test :: [[Int]] -> Int
//test list = length []


//Start = eliminateAvg [[9,3,-5,4,7,1],[5,7,4,3,2],[2,8,-4,0],[0,3,4,2]] // [4,2]
Start = eliminateAvg [[-2],[],[]] // [0,0]
//Start = eliminateAvg [[8,4,3],[9,0,-2],[0,1,9]] // [5,3]
//Start = eliminateAvg [] // []


 /// Bonus : eliminate negative number only then average the rest 
 
//Start = ( map (\sublist -> filter ( \ x = x >= 0 )  sublist )[[8,4,3],[9,0,-2],[0,1,9]] )

//eliminateNegative1 :: [[Int]] -> [[Int]]
//eliminateNegative1 list = map (\sublist -> filter ( \ x = x >= 0 )  sublist )list 

//eliminateAvg1 :: [[Int]] -> [Int]
//eliminateAvg1 list = map (\sublist -> (foldr (+) 0 sublist )/ length sublist ) ( eliminateNegative1 list ) 
