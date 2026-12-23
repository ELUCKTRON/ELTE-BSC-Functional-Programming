module midterm_2023_07_second_retake
import StdEnv

/*---------------------------------------------------------------
-- Functional Programming midterm reretake, 2023. July 7.

-- This solution was submitted and prepared by
-- < NAME NEPTUN > for the midterm reretake programming assignment of
-- the Functional Programming course.

-- I declare that this solution is my own work.

-- I have not copied or used third-party solutions.

-- I have not passed my solution to my classmates, neither made it public.
*/


//1. Remove 0
//Write a function that removes the zeros from a list. */

remove0 :: [Int] -> [Int]
remove0 list = [x\\x<-list | x <> 0 ]

//Start = remove0 [0,0,0,0,1,2,3,0,4,0,0,0,5,0,0,0,0,6,7,8,0] // 1,2,3,4,5,6,7,8]

/* 2. Change to 0
Write a  function that changes even numbers to 0 in a list.*/

change0 :: [Int] -> [Int]
change0 list = [if(isEven x)(0)(x)\\x<-list]

//Start = change0 [1..10] // [1,0,3,0,5,0,7,0,9,0]
//Start = change0 [1,6,4,8,9,10,11,13,16] // [1,0,0,0,9,0,11,13,0]

/* 3. Sum of dubles
Write a function to change to double all elements and sum them up. */

sumdouble :: [Int] -> Int
sumdouble list = sum (map (\x=x*2) list)

//Start = sumdouble [1..10] // 110

//Use the below lists for the following tasks

Names = ["Louis","Peter","Brian","Stewie"]
Ages = [30,35,5,2]
Relation = ["Wife","Husband","Dog","Baby"]
salary = [1000,1500,1,1]
expense = [1200,200,100,1000]

/* 4. Data processing
Summarize the above data such that the function takes these 5 lists 
and creates a list of tuples, one tuple should contain all info about one person.
input - above 5 lists
output - [("Louis",30,"Wife",1000,1200),("Peter",35,"Husband",1500,200),("Brian",5,"Dog",0,100),("Stewie",2,"Baby",0,1000)] */

summary :: [String] [Int] [String] [Int] [Int] -> [(String,Int,String,Int,Int)]
summary names ages relations salaries expenses = [(name,age,relation,salary,expense)\\name<-names & age<-ages & relation<-relations & salary<-salaries & expense<-expenses]


summaryTuple  = summary Names Ages Relation salary expense
//Start = summaryTuple 
//[("Louis",30,"Wife",1000,1200),("Peter",35,"Husband",1500,200),("Brian",5,"Dog",1,100),("Stewie",2,"Baby",1,1000)]

/* 5. High expense
Take the previous list of tuples and write a function
to find the person with highest highest expenses.
output - "Louis" */

highExp :: [(String,Int,String,Int,Int)] -> String
highExp [(x,y,a,b,c):xs] = search [(x,y,a,b,c):xs] (c) (x)
where 
     search [] maxexpense name = name
     search [(x,y,a,b,c):xs] maxexpense name
     | maxexpense < c = search xs c x 
     = search xs maxexpense name 

//Start = highExp summaryTuple // "Louis"

/* 6. High ratio
Write a function that takes the previous list of tuples and returns the 
relation of the person whose expense to salary ratio is the maximum. 
output = "Baby" */

maxRatio :: [(String,Int,String,Int,Int)] -> String
maxRatio [(x,y,a,b,c):xs] = search2 [(x,y,a,b,c):xs]  (c/b) (a)
where 
      search2 []  maxratio relation = relation
      search2 [(x,y,a,b,c):xs] maxratio relation
      |maxratio < (c/b) = search2 xs (c/b) (a)
      = search2 xs maxratio relation

//Start = maxRatio summaryTuple // "Baby"


/* 7. Oldest
Create a function that takes the list of tuple and returns all details 
of who is the oldest in the family, 1 dog year is 8 human years. */

toHumanAge :: [(String,Int,String,Int,Int)] -> [(String,Int,String,Int,Int)]
toHumanAge [] = []
toHumanAge [(x,y,a,b,c):xs]
| a == "Dog" = [(x,8*y,a,b,c)] ++ toHumanAge xs 
= [(x,y,a,b,c)] ++ toHumanAge xs

toHuman2 :: (String,Int,String,Int,Int) -> (String,Int,String,Int,Int)
toHuman2 (x,y,a,b,c)
| a =="Dog" = (x,y/8,a,b,c)
= (x,y,a,b,c) 


Oldest :: [(String,Int,String,Int,Int)] -> (String,Int,String,Int,Int)
Oldest [(x,y,a,b,c):xs] = search3 (toHumanAge [(x,y,a,b,c):xs])  (y) (x,y,a,b,c)
where 
      search3 []  maxage result = toHuman2 result
      search3 [(x,y,a,b,c):xs] maxage result
      |maxage < (y) = search3 xs (y) (x,y,a,b,c)
      = search3 xs maxage result

//Start = Oldest summaryTuple // ("Brian",5,"Dog",1,100)

/* 8. Divisible halfs
Write a function that takes a number and checks if its second half is divisible by the first half
E.g. - 224448 first half -> 224 , second half-> 448, 448 is divisible by 224 so output is True
For simplicity assume the number to be of even length.*/


//Start = 123456/10^(size (toString 123456)/2) 
//Start = 123456 rem (10^(size (toString 123456)/2))

secHalfDiv :: Int -> Bool
secHalfDiv a =  ( a rem (10^(size (toString a)/2)) ) rem ( a/10^(size (toString a)/2) ) == 0
        

//Start = secHalfDiv 224448 // True
//Start = secHalfDiv 224447 // False

/* 9. Occurences modified
Write a function that takes a list of integers modifies it in the following way
if there is more than one occurence of a number it is replaced by the total sum.
E.g. - input [1,4,2,3,2,3,3,3]
occurence of 1 -> 1 so it stays 1
occurence of 2 -> 2 so it becomes 2+2=4
occurence of 3 -> 4 so it becomes 3+3+3+3 = 12
occurence of 4 -> 1 so it stays 4
output - [1,4,4,12,4,12,12,12] */

occCounter :: Int [Int] -> Int
occCounter y [] = 0
occCounter y [x:xs]
| y == x = 1 + occCounter y xs
= occCounter y xs

occModify :: [Int] -> [Int]
occModify list = [(occCounter x list)*x \\x<-list ]


//Start = occModify [1,4,2,3,2,3,3,3] // [1,4,4,12,4,12,12,12]
//Start = occModify [1,2,1,1,1,1,2,2,2,2,3,1,2,3,5] // [6,12,6,6,6,6,12,12,12,12,6,6,12,6,5]


/* 10. L matrix
Write a function that takes a square matrix (list of lists) of Integer 
and returns if it is an L Matrix: all elements in first column and 
last row are 1 and rest are 0. Example:
 1 0 0 0
 1 0 0 0  is L matrix and returns true
 1 0 0 0
 1 1 1 1
 
 1 0 0
 0 0 0   is not L matrix because not all elements of first column are 1
 1 1 1   */

LorNot :: [[Int]] -> Bool
LorNot list = and [hd x == 1 && and (map (\z= z==1 )(last list)) \\x<-list]
//Start = LorNot [[1,0,0],[1,0,0],[1,1,1]] // True
//Start = LorNot [[1,0,0],[0,0,0],[1,1,1]] // False
Start = LorNot [[1,0,0,0],[1,0,0,0],[1,0,0,0],[1,1,1,0]] // False






