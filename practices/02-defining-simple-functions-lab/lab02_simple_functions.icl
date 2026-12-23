module lab02_simple_functions
import StdEnv

//Start = " Hello " 
/* Example-1
  Write a function called "addNum" which has 2 integer as parameters and returns the addition of them.
*/

addNum :: Int Int -> Int
addNum var1 var2 = var1 + var2

//Start = (addNum 6 8) + "hello" + (addNum 10 5) cant be done 
// 14
Start = addNum 10 5 // 15

/* Example-2
  Write a function called "multiNum" which has 2 integer as parameters and returns the multiplication of them.
*/
multiNum :: Int Int -> Int
multiNum x  y = x * y
//Start = multiNum 6 8 // 48
//Start = multiNum 10 5 // 50

/* Example-3
  Given 3 real parameters and return the multiplication of them.
*/

multiThree :: Real Real Real -> Real
multiThree a b c = a * b * c
//Start = multiThree 4.0 5.0 6.0 // 120
//Start = multiThree 2.0 3.0 4.0 // 24

/* Example-4
  A function with 2 arguments as integer, check if both values are the same.
*/
isSameInt :: Int Int -> Bool
isSameInt var1 var2  = var1 == var2
//Start = isSameInt 3 5 // False
// Start = isSameInt 5 5 // True
// Start = isSameInt -1 1 // False

/* Example-5
  Given 2 integer, a and b, return (the multiplication of 2 numbers / the addition of 2 numbers)
  Please use the above example-1 and example-2 for the solution.
*/

multiAdd :: Int Int -> Int
multiAdd var1 var2 = (var1 * var2) / ( var1 + var2 )
multiAdd2 :: Int Int -> Int
multiAdd2 var1 var2 = ( multiNum var1 var2 ) / ( addNum var1 var2 )
//Start = multiAdd2 4 10 //
// Start = multiAdd 7 6 //

/************************************************************************************************/

/*  
  1. Write a function called "doubleInt" which takes a single integer and returns the twice of its value. 
*/
doubleInt :: Int -> Int
doubleInt x = 2 * x
//Start = doubleInt 5

// 10
// Start = doubleInt 8 // 16

/************************************************************************************************/

/*
  2. Implement a function of 3 string parameters and return the string concatenation of them.
*/
StrCat :: String String String -> String
StrCat var1 var2 var3 = var1 +++ var2 +++ var3

//Start = StrCat "Hello" "World" "!" // "HelloWorld!"
// Start = StrCat "John" " " "Doe" // "John Doe"

/************************************************************************************************/

/*
  3. Given 2 integer numbers, first integer is the dividend, second integer is the divisor, 
  return the division of them.
*/
div :: Int Int -> Int
div var1 var2 = var1 / var2
//Start = div 10 2 // 5
// Start = div 9 3 // 3

/************************************************************************************************/

/* 
  4. Given a real number, return the real number which is the half of the given value. 
  (hint: division by 2.0)
*/
halfReal :: Real -> Real
halfReal var1 = var1 / 2.0

//Start = halfReal 5.0 // 2.5
// Start = halfReal 3.0 // 1.5

/************************************************************************************************/

/*
  5. Write a function with 1 integer as a parameter, which is the dividend and 
  returns the remainder of the given integer by 2.
  For Ex: if the input parameter is 5, then the function should return 1.
          if the input parameter is 10, then the function should return 0.
*/

remByTwo :: Int -> Int
remByTwo var1 = var1 rem 2
// Start = remByTwo 10 // 0
// Start = remByTwo 200 // 0
//Start = remByTwo 19 // 1

/************************************************************************************************/

/*
  6. Given 2 integer, x, y and check if y is a factor of x. (Factor means division results in 0 as a remainder)
*/
isFactorOf :: Int Int -> Bool
isFactorOf x y = x rem y ==0
// Start = isFactorOf 4 2 // True
// Start = isFactorOf 50 25 // True
//Start = isFactorOf 25 3 // False

/************************************************************************************************/

/*
  7. Write a function which takes an integer and check if it is even number or odd number.
  For Ex: if the input is 8, then the function should return True
  		  if the input is 15, then the function should return False
*/
isEvenFirst :: Int -> Bool
isEvenFirst x = x rem 2 ==0
// Start = isEvenFirst 3 // False
//Start = isEvenFirst 20 // True
//Start = isEvenFirst 0 // True

/*
  7.1 Solve the above question by calling the function of question 5.
*/
isEvenSecond :: Int -> Bool
isEvenSecond x = remByTwo x == 0
// Start = isEvenSecond 7 // False
//Start = isEvenSecond 4 // True
//Start = isEvenSecond 1 // False

/************************************************************************************************/

/*
  8. Given a and b, calculate the a power of b (a^b).
  For ex: 2^3 = 8; 2^2 = 4
*/
power :: Int Int -> Int
power a b = ( a^b ) 
//Start = power 2 3 // 8
//Start = power 10 10 // 10000000000

/************************************************************************************************/

/*
  9. Given the value of x which is integer, calculate this formula -> x^4 + 3*x^3 + 4*x^2
*/
formulaOne :: Int -> Int
formulaOne x = ( x ^ 4 ) + ( 3 * ( x ^ 3 ) ) + ( 4 * ( x ^ 2 ) )
//Start = formulaOne 5 // 1100
//Start = formulaOne 10 // 13400

/************************************************************************************************/

/*
  10. Given the value of x which is integer, calculate this formula -> x^4 + 3*x^3 + 4*x^2 + x - 10
  Solve the question by calling the function of question 9.
*/
formulaTwo :: Int -> Int 
formulaTwo x = formulaOne x + x - 10
//Start = formulaTwo 5 // 1095
//Start = formulaTwo 10 // 13400

/* ..................................IF ELSE .............................................................................
func :: Int -> String
func   var1
|  Bool = <             >
| Boll = <             >
=   <             >

*/
// even or odd statement

evenOdd :: Int -> String
evenOdd var
| ( ( var rem 2 ) == 0 ) = " its Even "
= " its odd "

//Start = evenOdd 7


/*
po :: Int Int -> Int
po a b
| b < 1 = 1
= a * po a ( b - 1 )

Start = po 2 4
 
*/









