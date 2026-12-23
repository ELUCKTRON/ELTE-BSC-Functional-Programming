module hw2_sum_odd_digits_and_number_to_words
import StdEnv

/*
 1. Given a positive integer, 
	find the summation of the odd digits 
	of the given number.
*/

oddlist :: Int -> [Int]
oddlist var
| var <= 0 = []
| var rem 2 <> 0 = [var rem 10 ] ++ oddlist ( var / 10 )
= [] ++ oddlist ( var / 10 )



oddDigits :: Int -> Int
oddDigits var = sum ( oddlist var )



Start = oddDigits 1589	// 15
//Start = oddDigits 8430 // 3
//Start = oddDigits 0 // 0
//Start = oddDigits 12345 // 9

/*
 2. Given a natural number, transform it into string representation.
	eg. 4342 -> "four-three-four-two"
*/

numbers :: Int -> String
numbers 0 = "zero"
numbers 1 = "one"
numbers 2 = "two"
numbers 3 = "three"
numbers 4 = "four"
numbers 5 = "five"
numbers 6 = "six"
numbers 7 = "seven"
numbers 8 = "eight"
numbers 9 = "nine"




intString :: Int -> String
intString var
| var < 0 = "Negative" +++ "-" +++ intString ( -1 * var )
| var < 10 = numbers var
= intString ( var / 10 ) +++ "-" +++ numbers ( var rem 10 )


//Start = intString 4342 // "four-three-four-two"
//Start = intString 7830 // "seven-eight-three-zero"
//Start = intString 000 // "zero"
//Start = intString 1010 // "one-zero-one-zero"
//Start = intString -2567
