module pt3_remove_middle_of_sublists
import StdEnv

/*
	1. Given a 2 dimensional list of integer, remove middle element of each sublist.

	Note:
	[1,2,3,4,5] -> [1,2,4,5] (removed 3 in the middle)
	[1,2,3,4,5,6] -> [1,2,4,5,6] or [1,2,3,5,6] (both are correct)
*/
removeMid :: [Int] -> [Int]
removeMid list = take (length list /2) list ++ drop (( length list / 2 ) + 1) list


//Start = removeMid [1,2,3,4,5,6]

removeSubMid :: [[Int]] -> [[Int]]
removeSubMid list = map removeMid list

//Start = removeSubMid [] // []
Start = removeSubMid [[1,2,3,4,5,6,7,8], [1,2,3,4,5], [3], [3,4], []]
// [[1,2,3,4,6,7,8],[1,2,4,5],[],[3],[]]

