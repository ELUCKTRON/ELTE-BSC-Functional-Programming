module hw4_string_ascii_sum_and_apply_functions
import StdEnv

/***** Please leave this block untouched *****/

charToString :: String -> [Char]
charToString str = fromString str

zeroAll ls = map (\x = 0) ls
oneAll ls = map (\x = 1) ls
doubleAll ls = map (\x = x*2) ls
tripleAll ls = map (\x = x*3) ls
halfAll ls = map (\x = x/2) ls
sqAll ls = map (\x = x^2) ls

falseAll ls = map (\x = False) ls
trueAll ls = map (\x = True) ls
trueFalse ls = [ result index \\ x <- ls & index <- [0..] ] where result index | isEven index = True = False

zeroStrAll ls = map (\x = "0") ls
oneStrAll ls = map (\x = "1") ls
falseStrAll ls = map (\x = "False") ls
trueStrAll ls = map (\x = "True") ls
/**********************************************/

/*
 1. Given a string,
	use the given function "charToString" to convert string into char list.
	remove any character that has an odd number in ascii table,
	return the summation of all the ascii number of the remaining list.
	https://www.asciitable.com/

	Hint:
	Start = toInt 'a' // 97
	Start = toInt 'c' // 99
	
	Start :: [Char]
	Start = fromString "HELLO" // ['H','E','L','L','O']
	
	Make sure to use the charToString function because the question is given as it is, 
	otherwise, there will be point deduction.

*/


sumOddChar :: String -> Int
sumOddChar var =  foldr (+) 0 [y \\ y <- map (\x = toInt x ) ( charToString var ) | isEven y ]

Start = sumOddChar "acefhijlnoprstuvxz"	// 1232
//Start = sumOddChar "aB1#cD2$eF3%gH4^" // 508
//Start = sumOddChar "*kK=lL+mM<nN>oO(pP)qQ{rR}sS[tT]" // 1164
//Start = sumOddChar "" // 0

/*****************************************************************************************************************************/

/*
 2. Given a list of function and a 2 dimensional list of integer. 
	Apply the  first function to the LAST sublist and the second function to the SECOND LAST sublist, and so on.
	
	[func1, func2, func3, func4] [[1,2,3,4][5,6,7,8][9,1,0,1,1,1,2],[4,9,2,3]]
	Result -> [func1 [4,9,2,3], func2 [9,1,0,1,1,1,2], func3 [5,6,7,8], func4 [1,2,3,4]]
*/

applyFunctions :: [([Int] -> [a])] [[Int]] -> [[a]]
applyFunctions fulist lists = [f sublist \\ f <- fulist & sublist <- reverse lists ] 


//Start = applyFunctions [ zeroAll, oneAll, doubleAll, tripleAll, halfAll, sqAll ] [[42,17],[33],[21,95,8,62,30],[77,9,4],[],[50,68,22,91]]
// [[0,0,0,0],[],[154,18,8],[63,285,24,186,90],[16],[1764,289]]

//Start = applyFunctions [ falseAll, trueAll, trueFalse, trueFalse, trueAll, falseAll ] [[42,17],[33],[21,95,8,62,30],[77,9,4],[],[50,68,22,91]]
//[[False,False,False,False],[],[True,False,True],[True,False,True,False,True],[True],[False,False]]

//Start = applyFunctions [ zeroStrAll, oneStrAll, falseStrAll, trueStrAll, zeroStrAll, oneStrAll ] [[42,17],[33],[21,95,8,62,30],[77,9,4],[],[50,68,22,91]]
// [["0","0","0","0"],[],["False","False","False"],["True","True","True","True","True"],["0"],["1","1"]]


 

