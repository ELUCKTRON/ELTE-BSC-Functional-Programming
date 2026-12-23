module pt1_pt2_yes_no_and_sum_of_odds
import StdEnv

/* PT1
	Given an integer and a boolean, and 
	return a string "YES" or "NO".
	if the given integer is divisible by 2 or the given boolean is False, 
	and then return "YES", 
	in other cases, return "NO".
*/

yesno :: Int Bool -> String
yesno var1 var2
| ( var1 rem 2 == 0 ) = "YES"
| var2 == False = "YES"
= "NO"

//Start = yesno 4 True // "YES"
//Start = yesno 4 False // "YES"
//Start = yesno 5 False // "YES"
//Start = yesno 5 True // "NO"

/**********************************************************************************/
/* PT2
	Given a natural number, n, 
	find the summation of the odd numbers in 0..n.
*/

oddSummation :: Int -> Int
oddSummation var
| var < 1 = 0
| var rem 2 == 0 =  oddSummation ( var - 1 )
= var + oddSummation ( var - 1 )


Start = oddSummation 10 // 25
//Start = oddSummation 19 // 100
//Start = oddSummation 0 // 0
//Start = oddSummation 12 // 36
