//---------------------------------------------------------------

module midterm_2021_04
import StdEnv

/*---------------------------------------------------------------
-- Functional Programming & mid-term, 2021. Apr. 9.

-- This solution was submitted and prepared by <Name, Neptun ID> for the mid-term assignment of the Functional Programming course.

-- I declare that this solution is my own work.

-- I have not copied or used third-party solutions.

-- I have not passed my solution to my classmates, neither made it public.

-- Students’ regulation of Eotvos Lorand University (ELTE Regulations Vol. II. 74/C.) states that as long as

-- a student presents another student’s work - or at least the significant part of it - as his/her own performance,

-- it will count as a disciplinary fault.

-- The most serious consequence of a disciplinary fault can be dismissal of the student from the University.
*/


// 1. Given a list of lists of tuples containing integers.
// Substitute each sublist with the number of tuples in that sublist having the property that the first element is greater than the second one.
// Example:
// [[(1,2),(2,2),(3,2)],[],[(5,2),(3,4)]] -> [1,0,1]
// [(1,2),(2,2),(3,2)] -> 1 (3,2)
// [] -> 0
// [(5,2),(3,4)] -> 1 (5,2)

// finished later
tuples_with_property :: [[(Int,Int)]] -> [Int]
tuples_with_property list = [ length [ 1 \\ (a,b)<-sub | a > b ] \\ sub<-list ]

Start = tuples_with_property [[(1,2), (2,2), (3,2)], [], [(5,2), (3,4)]] // [1,0,1]
// Start = tuples_with_property [[(5,3), (2,1122), (3123,21)], [(1,-123), (0,0)], [(5,2), (3222,4)], [(5,2), (3,4)]] // [2,1,2,1]
// Start = tuples_with_property [[(1,2), (2,2), (1,2)], [(2,2), (3,4)]] // [0,0]


// 2. Given a positive integer number. Create a list of lists like:
// [[n,n-1,..1,1,..,n],[n-1,n-2,..1,1,..,n-1]....[2,1,1,2],[1,1],[1,1],[2,1,1,2],.....[n-1,n-2,..1,1,..,n-1],[n,n-1,..1,1,..,n]]
// Example: for 3 the created list is:
// [[3,2,1,1,2,3],[2,1,1,2],[1,1],[1,1],[2,1,1,2],[3,2,1,1,2,3]]

// finished later
decreasing_list :: Int -> [[Int]]
decreasing_list n = rows ++ reverse rows
where
     rows = [ reverse [1..x] ++ [1..x] \\ x<-reverse [1..n] ]

// Start = decreasing_list 3 // [[3,2,1,1,2,3],[2,1,1,2],[1,1],[1,1],[2,1,1,2],[3,2,1,1,2,3]]
// Start = decreasing_list 5 // [[5,4,3,2,1,1,2,3,4,5],[4,3,2,1,1,2,3,4],[3,2,1,1,2,3],[2,1,1,2],[1,1],[1,1],[2,1,1,2],[3,2,1,1,2,3],[4,3,2,1,1,2,3,4],[5,4,3,2,1,1,2,3,4,5]]
// Start = decreasing_list 1 // [[1,1],[1,1]]


// 3. Write a function that takes a list of lists
// and a function. This function returns True if
// the length of each list and its position in the list of lists
// have the same output of the function
// example: [[1,2,1], [1,4]] isEven
// returns True because length of [1,2,1] is 3 and its position
// is 1 so isEven gives False for both of them, and same for [1,4]
// Note: position starts from 1 in this task.

// finished later
matchIndex :: [[a]] (Int -> b) -> Bool | == b
matchIndex list f = and [ f (length sub) == f i \\ sub<-list & i<-[1..] ]

// Start = matchIndex [[1,2,1], [1,4]] isEven // True
// Start = matchIndex [[1,2,1], [1,4]] (\x = x+1) // False
// Start = matchIndex [["a"], ["a", "b"]] ((+)5) //True
// Start = matchIndex [[1.0,6.0,11.0]] isOdd // True


// 4. Write a function which takes a list of lists
// and returns the biggest even sum of the sublists' sums
// example: [[1,2,3],[],[10,1],[2,2]] -> 6 because the sum
// of [1,2,3] is 6 and it is biggest even between the other sums
// 0, 11 and 4
// Note: sum of empty list is 0
// Note: if there is no even sums, return -1

// finished later
max_even_sum :: [[Int]] -> Int
max_even_sum list
| isEmpty evens = -1
= maxList evens
where
     evens = filter isEven (map sum list)

// Start = max_even_sum [[1,2,3],[],[10,1],[2,2]] //6
// Start = max_even_sum [[1,1], [9,9], [100,1]] //18
// Start = max_even_sum [[],[1]] //0
// Start = max_even_sum [[1],[3,4]] //-1


// 5. Given a list of lists of integers, for each list,
// extract the prime number and the palindrome number.
// (There is only one prime and only one palindrome in each sublist).

// finished later
extract :: [[Int]] -> [(Int, Int)]
extract list = [ (hd (filter isPrime sub), hd (filter isPalindrome sub)) \\ sub<-list ]

isPrime :: Int -> Bool
isPrime x = x > 1 && isEmpty [ y \\ y<-[2..x-1] | x rem y == 0 ]

isPalindrome :: Int -> Bool
isPalindrome x = digits == reverse digits
where
     digits = [ c \\ c<-:toString x ]

// Start = extract [] //[]
// Start = extract [[10,121,20,23], [71,62,81,999], [42,16,33,13], [4,23,91]] // [(23,121), (71,999), (13,33), (23,4)]
// Start = extract [[22,19,42], [21,47,909]] // [(19,22),(47,909)]


// 6. Given an integer, return a list that has all the prime factors of the given number.
// The list should contain the prime factors in ascending order.
// Note: we do not consider 1 a prime number.

// finished later
primeFactors :: Int -> [Int]
primeFactors x = removeDup (allFactors x 2)

// all prime factors with repetition: 12 -> [2,2,3]
allFactors :: Int Int -> [Int]
allFactors x d
| x < 2 = []
| d * d > x = [x]
| x rem d == 0 = [d : allFactors (x / d) d]
= allFactors x (d + 1)

// Start = primeFactors 0 // []
// Start = primeFactors 1 // []
// Start = primeFactors 17 // [17]
// Start = primeFactors 374 // [2, 11, 17]
// Start = primeFactors 672 // [ 2, 3,  7]
// Start = primeFactors 41533164779// [19, 23,31, 37, 41, 43, 47]


// 7. Calculate Euler's totient function phi(m).
// Euler's so-called totient function phi(m) is defined as the number of positive integers r (1 <= r < m) that are coprime with m.
// Example: m = 10: r = 1,3,7,9; thus phi(m) = 4. Note the special case: phi(1) = 1.
// Two integers a and b are coprime, if the only positive integer that divides (is a divisor of) both of them is 1.

// finished later
phi :: Int -> Int
phi 1 = 1
phi m = length [ r \\ r<-[1..m-1] | gcd r m == 1 ]

// Start = phi 1 // 1
// Start = phi 10 // 4
// Start = phi 12414 // 4136
// Start = phi 100 // 40
// Start = phi 1000000 // 400000


// 8. Determine the prime factors of a given positive integer.
// Construct a list containing the prime factors and their multiplicities.

// finished later
prime_factors_mult :: Int -> [(Int, Int)]
prime_factors_mult x = [ (p, length (filter ((==) p) factors)) \\ p<-removeDup factors ]
where
     factors = allFactors x 2

// Start = prime_factors_mult 4 // [(2,2)]
// Start = prime_factors_mult 315 // [(3,2), (5,1), (7,1)]
// Start = prime_factors_mult 204 // [(2,2), (3,1), (17,1)]
// Start = prime_factors_mult 230 // [(2,1), (5,1), (23,1)]
// Start = prime_factors_mult 251 // [(251,1)]
// Start = prime_factors_mult 676 // [(2,2), (13,2)]


// 9. You are given a list of segments and an interval.
// Each segment and interval is described with a tuple, which contains their left and right endpoints.
// Return segments from the list which intersect with the given interval.
// For example: (1, 4) intersects with (2, 7), but (1, 3) does not have an intersection with (5, 10).
// Ex. [(1,3), (2,5), (6,7), (4,7), (1,2)] (3, 5) -> [(1,3), (2,5), (4,7)]

// finished later
intersection :: [(Int,Int)] (Int,Int) -> [(Int,Int)]
intersection list (c,d) = [ (a,b) \\ (a,b)<-list | a <= d && c <= b ]

// Start = intersection [(1,3), (2,5), (6,7), (4,7), (1,2)] (3, 5) // [(1,3), (2,5), (4,7)]
// Start = intersection [(2,3), (2,5), (2,7), (5,7), (1,2)] (3, 5) // [(2,3),(2,5),(2,7),(5,7)]
// Start = intersection [] (3, 5) // []
// Start = intersection [(2,3), (2,5), (2,7), (5,7), (1,2)] (10, 15) // []


// 10. Given the list of tuples, where each tuple contains 3 integers. Write a function which
// sorts all numbers in ascending order, but keeps the sorted numbers in tuples of 3.
// Ex.: [(3,2,7),(1,6,8),(5,9,4)] -> [(1,2,3),(4,5,6),(7,8,9)]

// finished later
tuple_sort :: [(Int,Int,Int)] -> [(Int,Int,Int)]
tuple_sort list = group (sort (flatten [ [a,b,c] \\ (a,b,c)<-list ]))
where
     group [a,b,c:rest] = [(a,b,c) : group rest]
     group _ = []

// Start = tuple_sort [(3,2,7),(1,6,8),(5,9,4)] // [(1,2,3),(4,5,6),(7,8,9)]
// Start = tuple_sort [(1,4,6),(9,2,3),(4,12,34)] // [(1,2,3),(4,4,6),(9,12,34)]
// Start = tuple_sort [(2,43,12),(45,6,3),(12,34,56),(3,2,1)] // [(1,2,2),(3,3,6),(12,12,34),(43,45,56)]
// Start = tuple_sort [] // []

//---------------------------------------------------------------