module lab03_recursion_and_lists
import StdEnv

/*
	1.Given the positive integer N, return the summation of the numbers from 1..N using recursion.
	
	addn 5
	5 + addn 4
	5 + 4 + addn 3
	5 + 4 + 3 + addn 2
	5 + 4 + 3 + 2 + addn 1 
	5 + 4 + 3 + 2 + 1
	15
*/

addn :: Int -> Int
addn var
| var < 1 = 0
= var + addn ( var - 1 )

Start = addn 5 // 15
//Start = addn 10 // 55
//Start = addn 20 // 210

/*************************************************************************************/

/*
	2. Compute factorial of n recursively, where n! = n*(n-1)! .

	factor 5
	5 * factor 4
	5 * 4 * factor 3
	5 * 4 * 3 * factor 2
	5 * 4 * 3 * 2 * factor 1
	5 * 4 * 3 * 2 * 1 * factor 0
	5 * 4 * 3 * 2 * 1 * 1
	120

*/

factor :: Int -> Int
factor 0 = 1
factor var = var * factor( var - 1 ) 

//Start = factor 5 // 120

/*************************************************************************************/

/*
	3. Count the number of digits of a number.
*/

countDigits :: Int -> Int
countDigits 0 = 0
countDigits var = 1 + countDigits ( var / 10 )

//Start = countDigits 456 // 3

/*************************************************************************************/

/*
	4. Add the digits of a number e.g. for 123 is 6.

	sumDigits 12345
	5 + sumDigits 12345/10  =  5 + sumDigits 1234
	5 + 4 + sumDigits 1234/10 =  5 + 4 + sumDigits 123
	5 + 4 + 3 + sumDigits 123/10 =  5 + 4 + 3 + sumDigits 12 
	5 + 4 + 3 + 2 + sumDigits 12/10 =  5 + 4 + 3 + 2 + sumDigits 1 
	5 + 4 + 3 + 2 + 1
	15
*/

sumDigits :: Int -> Int
sumDigits 0 = 0
sumDigits var = ( var rem 10 )  + sumDigits ( var / 10 )


//Start = sumDigits 12345 // 15
//Start = sumDigits 5 // 5
//Start = sumDigits -54 // -9

/*************************************************************************************/

/*
	5. Write a function that takes two arguments, say x and n, and computes x^n.
	
	powerrec 2 4
	2 * powerrec 2 3
	2 * 2 * powerrec 2 2
	2 * 2 * 2 * powerrec 2 1
	2 * 2 * 2 * 2 * powerrec 2 0
	2 * 2 * 2 * 2 * 1
	16
*/



// in 2 versions - with recursion and without recursion.
power :: Int Int -> Int
power var1 var2 = var1 ^ var2

//Start = power 2 5 // 32

powerrec  :: Int Int -> Int
powerrec var1 0 = 1
powerrec var1 var2 = var1 * powerrec ( var1 ) ( var2 - 1 )

//Start = powerrec 2 0 // 1
//Start = powerrec 2 4 // 16

/*************************************************************************************/

/*
	6. Given a positive integer n, return the sum of the square of x where x belongsto 1..n 
	(1*1 + 2*2 + ... + n*n)
*/


sumsq :: Int -> Int
sumsq var
| var < 1 = 0
= var * var  + sumsq ( var - 1 )
//sumsq 0 = 0
//sumsq var = var * var + sumsq ( var - 1 )

//Start = sumsq 3 // 14

/*************************************************************************************/

/*
	7. Compute for a given positive n the sum of 2i*(2i+1), for i from 1 to n. E.g. for n=3 the sum is 68.

	f 3
	2*3*(2*3+1) + f 2
	2*3*(2*3+1) + 2*2*(2*2+1) + f 1
	2*3*(2*3+1) + 2*2*(2*2+1) + 2*1*(2*1+1) + f 0
	2*3*(2*3+1) + 2*2*(2*2+1) + 2*1*(2*1+1) + 0
	68

*/

form :: Int -> Int
form 0 = 0
form var = ( 2 * var ) * ( ( 2 * var ) + 1 ) + form ( var - 1 )

//Start = form 3 // 68

/*************************************************************************************/

/*
	8. Compute the sum 1+ 2*2 + 3*3*3 + 4*4*4*4 + 5*5*5*5*5 + ...+ n*n*n*...*n where n is a positive integer.

	sumpowers 3
	3^3 + sumpowers 2
	3^3 + 2^2 + sumpowers 1
	3^3 + 2^2 + 1^1 + sumpowers 0
	3^3 + 2^2 + 1^1 + 0
	27+4+1
	32
*/

sumpowers :: Int -> Int
sumpowers 0 = 0
sumpowers var = var ^ var + sumpowers ( var - 1 )

//Start = sumpowers 3	//32
//Start = sumpowers 5	//3413
//Start = sumpowers 0	//0

/*************************************************************************************/

/*
	9. Extract the middle element of a non-empty list. E.g. for [1..5] is 3, for [1..4] is 3.
	Return -1 if there is no middle element (empty list).
*/
first :: [Int] -> Int

first [x : y] = x

lastx :: [Int] -> Int
lastx [x] = x
lastx [x : y] = lastx y

//Start = tl [2..5]

middle :: [Int] -> Int
middle [] = -1
middle list = list !! ( length list / 2 )


//Start = last [1..5]
//Start = first [1..5] + last [1..5]
//Start = middle [1..5] // 3
//Start = middle [1..4] // 3
//Start = middle [1] // 1
//Start = middle [] // -1

/*************************************************************************************/

/*
	10. add 3 to every element of a list
*/

addThree :: [Int] -> [Int]
addThree [] = []
//addThree [x:y] = [ x+3 : addThree y ]
addThree [x:y] = [x+3] ++ addThree y

//Start = addThree [1,5,3,1,6]  // [4,8,6,4,9]  

/*************************************************************************************/

/*
	11. Compute the product of the elements of a list
*/

product :: [Int] -> Int
product [] = 1
product [x:y] = x * product y

//Start = product [1..5] // 120

/*************************************************************************************/

/*
	12. compute the double of the positive elements of a list [1, 2, -2, 3, -4] -> [2, 4, 6]
*/

doubleList :: [Int] -> [Int]
doubleList [] = []
doubleList [x:y] 
| x < 0 = doubleList y
=[ x * 2 : doubleList y ]


//Start = doubleList [1, 2, -2, 3, -4] // [2, 4, 6]

/*************************************************************************************/

/*
	13. Given 2 integers, a and b, return the list with b numbers of a.
	If a = 4, and b = 3, then return [4,4,4]
	If a = 5, and b = 2, then return [5,5]
*/

faux :: Int Int -> [Int]
faux a b
| b < 1  = []
= [a] ++ faux a ( b - 1 )
//faux a 0 = []
//faux a b = [a] ++ faux a ( b - 1 )

//Start = faux 4 3 // [4,4,4]
// Start = faux 10 4 // [10,10,10,10]

/*************************************************************************************/

/*
	14. Given an integer, n (n>0) and list of integer [a..b]. 
	Replicate all the elements of a list n times.
	e.g. n=3 and [3..6] ->
 	[[3,3,3],[4,4,4],[5,5,5],[6,6,6]]
 	
 	You can use the solution of problem 13 for replication.
*/


f5 :: Int [Int] -> [[Int]]
f5 var1 [] = []

f5 var1 var2 = [faux (hd var2) var1] ++ f5 var1 (tl var2)

//Start = f5 3 [3..6]	// [[3,3,3],[4,4,4],[5,5,5],[6,6,6]]
//Start = f5 2 [1..5]	// [[1,1],[2,2],[3,3],[4,4],[5,5]]

/*************************************************************************************/

/*
	15. Given a list of integer and an integer, n, delete all the elements equal to n
*/

// finished later
not_five :: Int [Int] -> [Int]
not_five n [] = []
not_five n [x:xs]
| x == n = not_five n xs
= [x : not_five n xs]

//Start = not_five 5 [5,4,5,4,3]  // [4,4,3]



//Start = [] ++ (tl [4,5,4,3]) 

//Start = "hi"