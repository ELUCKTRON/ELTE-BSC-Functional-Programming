module endterm_b

import StdEnv

/*---------------*/
/* 1.
Given two strings, your task is to replace each occurrence of 
characters of the second string in the first string with a hyphen ('-').
*/

occ :: String String -> [Char]
occ var1 var2 = removeDup [x\\x<-:var1 ,y<-:var2 | x == y  ]

hide :: String String -> String
hide var1 var2 = {if(isMember x list)('-')(x) \\ x <-:var1 }
where 
   
   list = occ var1 var2
	
//Start=hide "Hello World" "l" //"He--o Wor-d"
//Start=hide "Introduction to Functional Programming" "ducinm" 
//"I-tro---t-o- to F---t-o-al Progra----g"
//Start=hide "Life itself is a quotation." "itou"
//"L-fe --self -s a q---a---n."

/*---------------*/
/* 2. 
Write a function that takes a string and returns a new string 
with the middle element appended at the end of the string 
as many times as the length of the string.
Eg. Input: "apple",  middle element -> p, length =  5
output: "appleppppp"
*/

mkstr :: Char Int -> String 
mkstr char 0 = ""
mkstr char var = toString char +++ mkstr char (var-1)

f1 :: String -> String
f1 var = var +++ mkstr (middle) (length)
where 
     length = size var
     middle = var.[(length - 1) / 2]
		
//Start = f1 "apple" // "appleppppp"
//Start = f1 "pear" // "peareeee"
//Start = f1 "" // ""

/*---------------*/
/* 3.
Determine if the given strings are anagrams. An Anagram is 
a word or phrase formed by rearranging the letters of a 
different word or phrase, typically using all the original 
letters exactly once. Note that, your function should be 
case insensitive. Also, you shouldn't consider spaces.
Eg. "William Shakespeare" "I am a weakish speller" -> True
    "anagram" "nagaram" -> True
    "rat" "car" -> false
Tip: you can use isAlpha built-in method.
*/

// finished later
isAnagram :: String String -> Bool
isAnagram var1 var2 = letters var1 == letters var2
where
     letters var = sort [toLower x \\ x<-:var | isAlpha x]

//Start = isAnagram "William Shakespeare" "I am a weakish speller" // True
//Start = isAnagram "Listen" "Silent" // True
//Start = isAnagram "anagram" "nagaram" // True
//Start = isAnagram "rat" "car" // False
//Start = isAnagram "hello" "world" // False

/*---------------*/
/* 4.
Write a function that sorts a list of arrays based on the 
minimum of each array, while preserving the order of elements 
within each array and maintaining the original order 
of arrays that have equal minimum.
*/

mini :: {a} -> a | Ord a
mini array = minList [x\\x<-:array]

sortM :: [{a}] -> [{a}] | Ord a
sortM list = sortBy (\x y = mini x < mini y ) list

//Start = sortM [{2,2,2},{8,8},{4,4},{3,3,3,3},{2}] 
// [{2,2,2},{2},{3,3,3,3},{4,4},{8,8}]]
//Start = sortM [{5.0},{3.0,3.0,3.0},{2.0,4.0},{1.0,1.0,1.0,1.0}] 
// [{1,1,1,1},{2,4},{3,3,3},{5}]
//Start :: [{Int}]
//Start = sortM [] // []

/*---------------*/
:: University = {uniName::String,students::[Student],teachers::[Teacher]}
:: Teacher = {name::String,subject::String}
:: Student = {studentName::String,age::Int,grades::{Int},favoriteTeacher::Teacher}

ELTE::University
ELTE={uniName="ELTE",students=[Marko,Nikola,Josh,Dame],teachers=[Mary,Peter,John]}
BMI::University
BMI={uniName="BMI",students=[Ana,Josh,Sofi,Nikola],teachers=[Viktor,John,Peter]}
EmptyUni::University
EmptyUni={uniName="Empty",students=[],teachers=[]}

Peter::Teacher
Peter={name="Peter",subject="Functional"}
Viktor::Teacher
Viktor={name="Viktor",subject="Math"}
Mary::Teacher
Mary={name="Mary",subject="OOP"}
John::Teacher
John={name="John",subject="Functional"}

Marko::Student
Marko={studentName="Marko",age=19,grades={4,4,4,5},favoriteTeacher= Mary}
Sofi::Student
Sofi={studentName="Sofi",age=22,grades={5,5,4,5,5},favoriteTeacher=John}
Dame::Student
Dame={studentName="Dame",age=21,grades={2,3,4,5},favoriteTeacher=Peter}
Ana::Student
Ana={studentName="Ana",age=18,grades={5,5,5,5},favoriteTeacher=Viktor}
Nikola::Student
Nikola={studentName="Nikola",age=19,grades={4,4,4,4,2},favoriteTeacher=Peter}
Nik::Student
Nik={studentName="Nik",age=20,grades={4,4,4,4,3},favoriteTeacher=Peter}
Nik2::Student
Nik2={studentName="Nik2",age=22,grades={4,4,4,4,5},favoriteTeacher=Peter}
Josh::Student
Josh={studentName="Josh",age=22,grades={4,5,5},favoriteTeacher=John}

/*---------------*/
/* 5.
Given the above records, write a function that takes 
an array of Universities and returns a list of those 
names that are favourite Teachers of all students that 
have a gpa more than 4.6, there should be no duplicates.
*/

gpa :: Student -> Real
gpa s = toReal(sum g)/toReal(length g)
	where g = [a \\ a<-:s.grades]
	
bestSub :: {University} -> [String]
bestSub u = removeDup (flatten [[x.favoriteTeacher.name \\ x<-y.students | gpa x >4.6] \\ y<-:u])

//Start = bestSub {ELTE} // ["John"]
//Start = bestSub {ELTE,BMI,EmptyUni}// ["John","Viktor"]

/*---------------*/
/* 6.
Student of the year needs to be awarded to the 
student who is the oldest and has the best gpa.
Write a function that takes a university and returns 
the (name,age,gpa) pair of the awarded student.
*/

instance < Student
	where
	(<) s1 s2 = (s1.age>=s2.age) && ((gpa s1)>=(gpa s2))

award :: University -> (String,Int,Real)
award u = (y.studentName,y.age,gpa y)
	where y = (hd(sort u.students))

//Start = award ELTE // ("Josh",22,4.66666666666667)
//Start = award BMI // ("Ana",18,5)

/*---------------*/
/* 7.1 5p
Make 3 new types Day, Date and DateStamp.
Day is enumeration of the values Mon/Tue/Wed/Thu/Fri/Sat/Sun.
Date is a type synonym for a triple tuple of the type 
(Int,String,Int) having day, month and year.
DateStamp is a type synonym for a tuple of (Date,Day).
*/
 
:: Day = Mon | Tue | Wed | Thu | Fri | Sat | Sun
:: Date :== (Int,String,Int)
:: DateStamp :== (Date, Day)

d1 :: Date
d1 = (2,"Jan",2024)
d2 :: Date
d2 = (10,"Aug",2023)
d3 :: Date
d3 = (8, "Apr",2023)
ds1 :: DateStamp
ds1 = (d1, Sun)
ds2 :: DateStamp
ds2 = (d1, Tue)
ds3 :: DateStamp
ds3 = (d2, Sun)
ds4 :: DateStamp
ds4 = (d3, Mon)



//Start = ds2 // (Tue,(2,"Jan",2024))
//Start = d2 // (10,"Aug",2023)

/*---------------*/
/* 7.2 5p
Write a function that takes a DateStamp and checks if the 
datestamp refers to the first Monday or Tuesday of the month. 
Assume that first Monday or Tuesday can be confirmed if the 
day is Monday or Tuesday and the day number is less than 5.
*/

firstday :: DateStamp -> Bool
firstday (d, Mon) = (fst3 d) < 5
firstday (d, Tue) = (fst3 d) < 5
firstday _ = False

//Start = firstday ds1 // False
//Start = firstday ds2 // True
//Start = firstday ds3 // False
//Start = firstday ds4 // False

/*---------------*/
/* 8.
Write a function that takes an array of DateStamps and 
sorts them based on the Day (for same days any order is good).
*/

dd :: [Day]
dd = [Mon,Tue,Wed,Thu,Fri,Sat,Sun]

instance == Day
	where
		(==) Mon Mon = True
		(==) Tue Tue = True
		(==) Wed Wed = True
		(==) Thu Thu = True
		(==) Fri Fri = True
		(==) Sat Sat = True
		(==) Sun Sun = True
		(==) _ _ = False

instance < Day
	where
		(<) d1 d2 = (hd[n \\ x<-dd & n<-[1..7] | x==d1]) < (hd[n \\ x<-dd & n<-[1..7] | x==d2])		

sortDS :: {DateStamp} -> {DateStamp}
sortDS d = {x\\x<-(sort [a \\ a<-:d])}

//Start = sortDS {ds1,ds2} //{((2,"Jan",2024),Tue),((2,"Jan",2024),Sun)}
//Start = sortDS {ds1,ds2,ds3,ds4} 
//{((2,"Jan",2024),Tue),((2,"Jan",2024),Sun),((8,"Apr",2023),Mon),((10,"Aug",2023),Sun)}

/*---------------*/
/* 9.
Given a class 'Op' for any type a with the '--' binary operator, 
which takes 2 arrays of any type a and returns an array of 
any type a elements. Write an instance to define '--' operator 
for arrays of Char type, which is the intersection of its given 
arguments in sorted order without duplicates. 
*/

class Op a 
where
    (--) :: {a}  {a} -> {a}
   
instance Op Char
where
	(--) a b = { z \\ z <- removeDup(sort([x \\ x <- c1 | (isMember x c2)]++ [y\\y <- c2 |(isMember y c1)]))}
	where c1=[x \\ x <-: a]
		  c2=[x \\ x <-: b]
		  
//Start={'a','b'} -- {'b','c'} //{'b'}
//Start={'h','e','l','l','o'} -- {'w','o','r','l','d'} //{'l','o'}
//Start={'h','e','l','l','o','g','o','o','d'} -- {'m','o','r','n','i','n','g'} 
//{'g','o'}


/*---------------*/
:: Tree a = Node a (Tree a) (Tree a) 
          | Leaf
          
atree = (Node 2 (Node 3 (Node 1 Leaf Leaf) Leaf) Leaf)
ctree = Node 1 (Node 2 (Node 8 Leaf Leaf)(Node 9 (Node 4 (Node 16 Leaf Leaf) Leaf) Leaf)) (Node 7 (Node 3 Leaf Leaf)(Node 2 Leaf Leaf))

/* 10.
Given a tree structure, write a function transformTree that 
takes a tree and transforms it based on the following rules:
a. Swap the left and right subtrees of every node.
b. Subtract the value of its own depth from the node.
c. Repeat for all nodes.
example:
             10              level 1
            / \
           5   15            level 2
          / \  / \
         3   7 12 18         level 3
        / \
       1   9				 level 4
       
transformedTree:
             9               level 1
            / \
           13   3            level 2
          / \   / \
         15  9 4   0         level 3
        		   / \
       			  5   -3	 level 4
*/

tree1 = Node 10 (Node 5 (Node 3 (Node 1 Leaf Leaf) (Node 9 Leaf Leaf)) (Node 7 Leaf Leaf)) (Node 15 (Node 12 Leaf Leaf) (Node 18 Leaf Leaf))
tree2 = Node 12 (Node 8 (Node 4 Leaf Leaf) (Node 7 (Node 6 Leaf Leaf) Leaf)) (Node 10 Leaf (Node 15 Leaf (Node 14 Leaf Leaf)))

transWithDepth :: (Tree Int) Int -> (Tree Int)
transWithDepth Leaf depth = Leaf
transWithDepth (Node x le ri) depth = Node (x-depth) (transWithDepth ri (depth+1)) (transWithDepth le (depth+1))

transTree :: (Tree Int) -> (Tree Int)
transTree tree = transWithDepth tree 1

//Start = transTree tree1 
//(Node 9 (Node 13 (Node 15 Leaf Leaf) (Node 9 Leaf Leaf)) (Node 3 (Node 4 Leaf Leaf) (Node 0 (Node 5 Leaf Leaf) (Node -3 Leaf Leaf))))
//Start = transTree tree2
//(Node 11 (Node 8 (Node 12 (Node 10 Leaf Leaf) Leaf) Leaf) (Node 6 (Node 4 Leaf (Node 2 Leaf Leaf)) (Node 1 Leaf Leaf)))

/*---------------*/
/* 11.
Write a function that takes a tree of type Int and 
replaces the Leaf whose parent has an odd value
with the (Node 0 Leaf Leaf).
*/

isLeaf :: (Tree Int) -> Bool
isLeaf Leaf = True
isLeaf _ = False

repL :: (Tree Int) -> (Tree Int)
repL Leaf = Leaf
repL (Node x le ri)
| (isOdd x) && (isLeaf le) && (isLeaf ri) = Node x (Node 0 Leaf Leaf) (Node 0 Leaf Leaf)
| (isOdd x) && (isLeaf le) = Node x (Node 0 Leaf Leaf) (repL ri)
| (isOdd x) && (isLeaf ri) = Node x (repL le) (Node 0 Leaf Leaf)
= Node x (repL le) (repL ri)

//Start = repL atree // (Node 2 (Node 3 (Node 1 (Node 0 Leaf Leaf) (Node 0 Leaf Leaf)) (Node 0 Leaf Leaf)) Leaf)
//Start = repL ctree 
//(Node 1 (Node 2 (Node 8 Leaf Leaf) (Node 9 (Node 4 (Node 16 Leaf Leaf) Leaf) (Node 0 Leaf Leaf))) (Node 7 (Node 3 (Node 0 Leaf Leaf) (Node 0 Leaf Leaf)) (Node 2 Leaf Leaf)))

/*---------------*/
/* 12.
Given a binary search tree and an int, return a list 
of all the elements along the path from the root node 
to the double of the int we are looking for. Assume that 
the tree contains unique elements. If the int does 
not exist in the tree return an empty list. */

bst1 = (Node 1 Leaf (Node 20 (Node 3 (Node 2 Leaf Leaf) (Node 4 Leaf (Node 12 (Node 5 Leaf Leaf) Leaf))) (Node 45 (Node 34 (Node 22 Leaf Leaf) Leaf) (Node 112 (Node 53 Leaf Leaf) Leaf))))
bst2 = (Node 1 Leaf (Node 20 (Node 7 Leaf (Node 12 (Node 11 (Node 9 Leaf Leaf) Leaf) Leaf)) Leaf))
bst3 = (Node 1 Leaf (Node 20 (Node 3 (Node 2 Leaf Leaf) (Node 4 Leaf (Node 10 (Node 8 Leaf Leaf) Leaf))) (Node 45 (Node 34 (Node 22 Leaf Leaf) Leaf) (Node 112 (Node 53 Leaf Leaf) Leaf))))



pathTo :: (Tree Int) Int -> [Int]
pathTo Leaf _ = []
pathTo tree i
# list = pt tree i
| last list == 2*i = list
= []

where 
   pt Leaf var = []
   pt (Node x left right ) var
   | 2*var < x = [x] ++ pt left var
   | 2*var > x = [x] ++ pt right var
   = [x] 

Start = pathTo bst1 6 //[1,20,3,4,12]
//Start = pathTo bst2 10 // [1,20]
//Start = pathTo bst3 17 // [1,20,45,34]
//Start = pathTo bst3 54 // []
/*---------------*/


