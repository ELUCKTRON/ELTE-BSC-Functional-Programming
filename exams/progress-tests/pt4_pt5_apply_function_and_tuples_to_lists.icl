module pt4_pt5_apply_function_and_tuples_to_lists
import StdEnv

/* PT4
	Given a function and a 2-D list of integer.
	Return the 2-D list by applying the given function 
	to each sublist which doesn't contain the negative number.
	
	(meaning: if the sublist contains a negative number, 
			  don't consider to apply the given function on that sublist and
			  don't take it into the output as well).
			  
	Example: 
	doubleAll and [[4,3,2,5,4,3],[1,0,9,0,7,3,2],[4,7,9,-4], [-8,6,1]]
	
	result => [doubleAll [4,3,2,5,4,3], doubleAll [1,0,9,0,7,3,2]] => [[8,6,4,10,8,6],[2,0,18,0,14,6,4]]
				[4,7,9,-4] and [-8,6,11] are not considered as they contains a negative number.

*/


doubleAll ls = map (\x = x*2) ls
trueFalse ls = [ result index \\ x <- ls & index <- [0..] ] where result index | isEven index = True = False

oneToAll :: ([Int] -> [a]) [[Int]] -> [[a]]
oneToAll f list = [f x \\ x<-list | and ( map (\y = y >= 0) x) ]

Start = oneToAll doubleAll [[4,3,2,5,4,3],[1,0,9,0,7,3,2],[4,7,9,-4], [-8,6,1]] // [[8,6,4,10,8,6],[2,0,18,0,14,6,4]]
//Start = oneToAll trueFalse [[4,3,2,5,4,-3],[1,0,-9,0,7,3,2],[4,7,9,4], [8,6,1]] // [[True,False,True,False],[True,False,True]]

/* PT5

	Given a list of tuple (Int, Int, Int), representing (start, end, times).
	Generate the 2-D list by transforming 
	each tuple (start, end, times) into the list [start, start+times, start+times+times, .. , last]
	where last <= end.
	
	The input is guaranteed that
	in case of positive in times => start is always less than end
	in case of negative in times => start is always greater than end
	
	Example:[(0,40,10),(2,16,2),(20,50,3),(13,2,-2)]
	
			(0,40,10) => [0, 10, 20, 30, 40]
	
			(2,13,2) => [2, 4, 6, 8, 10, 12]
	
			(20,50,3) => [20, 23, 26..48]
	
			(13,2,-2) => [13,11,9,7,5,3]
	
	result => [[0, 10, 20, 30, 40],[2, 4, 6, 8, 10, 12],[20, 23, 26..50], [13,11,9,7,5,3]]
*/

tupleToList :: [(Int, Int, Int)] -> [[Int]]
tupleToList list = [[x,x+z..y] \\ (x,y,z)<-list ]
//Start = tupleToList [(0,40,10),(2,13,2),(20,50,3)] // [[0,10,20,30,40],[2,4,6,8,10,12],[20,23,26,29,32,35,38,41,44,47,50]]
//Start = tupleToList [(40,0,-10),(13,2,-2),(50, 50,2)] // [[40,30,20,10,0],[13,11,9,7,5,3],[50]]


