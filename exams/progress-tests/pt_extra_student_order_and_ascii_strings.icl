module pt_extra_student_order_and_ascii_strings
import StdEnv

:: University = Elte | Corvinus | BME

:: Student={id::Int
           ,uni::University
           ,grades::[Int]}
														// avg of grades (just for testing purpose)
stu1 = { id = 1, uni = Elte, grades = [4,3,5,2,1,5] } 	// 3.33
stu2 = { id = 2, uni = BME, grades = [1,2,3,5,1] } 		// 2.4
stu3 = { id = 3, uni = Corvinus, grades = [2,3,5] } 	// 3.33
stu4 = { id = 4, uni = BME, grades = [] }				// 0.0
stu5 = { id = 5, uni = Elte, grades = [1,2,3,1,1]}  	// 1.6 
stu6 = { id = 6, uni = Corvinus, grades = [1] } 		// 1

/*
 1. Overload < operator for Student,
	Student A is less than student B if A has less average grade than B and the id of A is less than the id of B.
*/
avGrade :: [Int] -> Real
avGrade [] = 0.0
avGrade list = avg[ toReal x \\x<-list]

//Start = avGrade stu1.grades 

instance < Student
where
   (<) stA stB =  (avGrade stA.grades) < (avGrade stB.grades) && stA.id < stB.id

Start = stu2 < stu3 // True
//Start = stu1 < stu2 // False
//Start = stu1 < stu3 // False
//Start = stu4 < stu5 // True

/*
 2. Given a list of string, remove all the string that has the even ascii summation 
 	Char to Int can be converted with toInt function.
 	toInt 'c' -> 99 
*/

removeEvenStr :: [String] -> [String]
removeEvenStr list = [ x \\ x<-list | (sum [ toInt y\\y<-:x]) rem 2 <> 0 ]

//Start = removeEvenStr ["AppLE", "BaNAna", "ElEpHaNT"] // ["BaNAna","ElEpHaNT"]
//Start = removeEvenStr [""] // []
//Start = removeEvenStr [] // []



