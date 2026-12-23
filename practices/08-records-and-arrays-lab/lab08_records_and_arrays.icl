module lab08_records_and_arrays
import StdEnv

MyArray :: {Int}
MyArray = {1,3,5,7,9} 

//Start = MyArray
//Start = MyArray.[2] // 5

arrayToList :: {Int} -> [Int]
arrayToList arr = [x \\ x <-: arr]

listToArray :: [Int] -> {Int}
listToArray list = {c \\ c <- list}

charsToStr :: [Char] -> String
charsToStr charList = {x \\ x <- charList}

//Start = "Clean".[2] // e
//Start = charsToStr ['c','l','e','a','n']

MapArray1 :: (Int -> Int) {Int} -> {Int}
MapArray1 f a = {f e \\ e <-: a}

//Start :: {Int}
//Start = MapArray1 inc MyArray

/*****************************************************************************************/

:: Person = { name :: String
            , birthdate :: (Int,Int,Int)
            , fpprogramer :: Bool
            }

IsfpUser :: Person -> String
IsfpUser {fpprogramer = True} = "Yes"
IsfpUser _                    = "No"

/*
Start = IsfpUser { name = "Me",
	               birthdate = (1,1,1999),
                   fpprogramer = True
                 }    // "Yes"
*/

:: Q = { 
		 nom :: Int,
		 den :: Int
       } 
       
QZero :: Q       
QZero = { nom = 0, den = 1 }    
QOne :: Q
QOne = { nom = 1, den = 1 }

simplify :: Q -> Q
simplify {nom=n,den=d}
  | d == 0 = abort " denominator is 0"
  | d < 0  = { nom = ~n/g, den = ~d/g}
  | otherwise =  { nom = n/g, den = d/g}
  where g = gcd n d

mkQ :: Int Int -> Q
mkQ n d = simplify { nom = n, den = d } 

// { nom=81 , den = 90 }

//Start = mkQ 81 90

/*****************************************************************************************/

/*
 1. Create arrays using comprehensions for the followings:
  a. powers of 10 from 1st to the 10th
  b. {(0,0),(1,1),..., (10,10)}
  c. {100, 50, 25, 12, 6, 3, 1} 
*/

arrayA :: {Int}
arrayA = {10 ^ x \\ x<- [1..10]}

//Start :: {Int}
//Start = arrayA

arrayB :: {(Int,Int)}
arrayB = {(x,x)\\ x<- [0..10]}

//Start :: {(Int,Int)}
//Start = arrayB

f :: Int -> [Int] 
f n = takeWhile((<) 0) (iterate (\x = x/2) n)

//Start = takeWhile((<) 0) iterate (\x = x/2) 100
arrayC :: Int -> {Int}
arrayC n = {x \\ x<-(f n) }
//Start = f 100 

//Start :: {Int}
//Start = arrayC 100

/*****************************************************************************************/

/*
 2. Write a function to test the equality of rational numbers.
*/
IsEqual :: Q Q -> Bool
IsEqual q1 q2 = q1.nom * q2.den == q1.den * q2.nom

//Start = mkQ 81 90
//Start = IsEqual (mkQ 81 90) (mkQ 9 10)
//Start = IsEqual { nom = 10, den = 10 } QOne // 1/1 = 10/10
//Start = IsEqual { nom = 1, den = 2 } { nom = 10, den = 101 }

/*****************************************************************************************/

/*
 3. Given the University algebraic type of 3 university names
	and the Student record type of id, university and list of grades.

	Select from an array of students the ones that have more then n grades,
	and return a list of (id,uni) pairs of such students.
*/

//  enum
:: University = Elte | Corvinus | BME
// these are strings without " " , but it has to start with CAPITAL letter

:: Student={
			id::Int,
            uni::University,
            grades::[Int]
           }
           
arrSt = {
			{
				id = 1,
				uni = Elte,
				grades=[]
			},
			{
				id = 2,
				uni = BME,
				grades = [5,5,5]
			},
			{
				id = 3,
				uni = Corvinus,
				grades = [5,5,5,5]
			}
		}


moreThanNGrades :: {Student} Int -> [(Int,University)]
moreThanNGrades     arrayStudent n = map (\student = (student.id,student.uni)) (filter (\student = (length student.grades) > n ) listStudent)
where 
       listStudent = [ student \\ student <-: arrayStudent ]
       
       
moreThanNGrades1 :: {Student} Int -> [(Int,University)]
moreThanNGrades1 arrayStudents n = [ (student.id,student.uni) \\ student<-:arrayStudents | length (student.grades) > n]
Start = moreThanNGrades arrSt 1 // [(2,BME),(3,Corvinus)]
//Start = moreThanNGrades1 arrSt 1

/*****************************************************************************************/

/*
 1. Given a character and a String, remove the given character from the string
*/

// finished later
remChar :: Char String -> String
remChar c str = { x \\ x<-:str | x <> c }

//Start = remChar 'c' "hello" // "hello"
//Start = remChar 'a' "apple" // "pple"
//Start = remChar 'm' "midterm" // "idter"

/*****************************************************************************************/

/*
 2. Given an array of lists of integers and an integer, 
    keep the lists whose difference between max and min element squared is greater than the given number
    There are no [] in the array.
*/

// finished later
minMaxDiff::{[Int]} Int->{[Int]}
minMaxDiff array n = { x \\ x<-:array | (maxList x - minList x) ^ 2 > n }

//Start = minMaxDiff {[1,21,2],[1,1,1,1,1],[1]} 5//{[1,21,2]}
//Start = minMaxDiff {[1,21],[1..10],[4,3]} 5//{[1,21],[1,2,3,4,5,6,7,8,9,10]}
//Start = minMaxDiff {[1..10],[5..6]} -3//{[1,2,3,4,5,6,7,8,9,10],[5,6]}

/*****************************************************************************************/

/*
 3. Given an array of integer, find max of it and return new array which has 
    all occurrences of maximum removed.
    E.g. {1,4,5,3,3,2,4,5,1,3,4} max is 5 -> {1,4,3,3,2,4,1,3,4}.
*/

// finished later
rem_max :: {Int} -> {Int}
rem_max array = { x \\ x<-:array | x <> biggest }
where
     biggest = maxList (arrayToList array)

//Start = rem_max {1,4,5,3,3,2,4,5,1,3,4} //{1,4,3,3,2,4,1,3,4}
//Start = rem_max {1,42,42,52,452,4} // {1,42,42,52,4}
//Start = rem_max {5} // {}
//Start = rem_max {} // {}

/*****************************************************************************************/

/*

 4. Given two arrays, return new array such that i-th element of it is 
    maximum of i-th element of first and second arrays.
    E.g. when we calculate 5th element of result array, we look at 
    5th element of first and 5th element of second arrays, and choose maximum of the two.
    You can assume that arrays have same length.

*/

// finished later
maxOfTwo :: {Int} {Int} -> {Int}
maxOfTwo array1 array2 = { max x y \\ x<-:array1 & y<-:array2 }

//Start = maxOfTwo {} {} // {}
//Start = maxOfTwo {1} {5} // {5}
//Start = maxOfTwo {1,5,4} {2,3,6} // {2,5,6}
//Start = maxOfTwo {1,2,3,4,5} {1,2,3,4,5} // {1,2,3,4,5}

/*****************************************************************************************/

/*
 5. You are given array of integers.
	The function should return true if each value appears at least twice 
	in the array, and it should return false
	if any element is distinct.

*/

// finished later
appearTwice :: {Int} -> Bool
appearTwice array = and [ length [ y \\ y<-:array | x == y ] >= 2 \\ x<-:array ]

//Start = appearTwice {1,2,3,1,3,2,2,2} // True
//Start = appearTwice {1,2,3,4,3,2,1} // False
//Start = appearTwice {1,1,1,3,3,4,3,2,4,2} // True

/*****************************************************************************************/

/*
 6. An array is monotonic if it is either monotone increasing or monotone decreasing
	A is monotone increasing if for all i<=j, A[i]<=A[j]
	A is monotone decreasing if for all i<=j, A[i]>=A[j]
	
	Given array, your task is to decide if it is monotonic.
*/

// finished later
isMonotonic :: {Int} -> Bool
isMonotonic array = and [ x <= y \\ (x,y)<-neighbours ] || and [ x >= y \\ (x,y)<-neighbours ]
where
     list = arrayToList array
     neighbours = [ (x,y) \\ x<-list & y<-drop 1 list ]

//Start = isMonotonic {6,5,4,4} // True
//Start = isMonotonic {1,3,2} // False
//Start = isMonotonic {1,2,4,5} // True
//Start = isMonotonic {1,1,1} // True

/*****************************************************************************************/

/* 
 7. Given an integer array and the integer list, which is an index list. 
	
	Return the list of integers, which are the values at the indecses of the given array. 
	Indexing starts at 0.

	Ex: 
		{23,45,346,6,7,73,92} [0,2,3,4,6] => [23,346,6,7,92]
		If the given index is invalid, then no need to include it.
		
		{23,45,346,6,7,73,92} [6,-10,1,0,8] => [92,45,23]
		Index -10 and 8 are ignored because they are out of bound. 

*/

// finished later
subList :: {Int} [Int] -> [Int]
subList array list = [ array.[i] \\ i<-list | i >= 0 && i < size array ]

//Start = subList {23,45,346,6,7,73,92} [0,2,3,4,5] // [23,346,6,7,73]
//Start = subList {-23,0,90,76,354,7} [1,0,-5,8] // [0,-23]
//Start = subList {} [3,5,-6,2] // []
//Start = subList {4,3,6,7,8} [-1,-2] // []
