module hw_extra_operator_instances_and_dictionary
import StdEnv

::Department = {
		deptno:: Int,
		dname :: String,
		loc :: String
	} 

::Employee = {
		ename :: String,
		sal :: Int,
		dept :: Department
	}
	
::SalaryCategory = {
	min :: Int,
	max :: Int,
	category :: Int
	}

dept1 = { deptno = 10, dname = "Sales", loc = "New York" }
dept2 = { deptno = 20, dname = "Marketing", loc = "Los Angeles" }
dept3 = { deptno = 30, dname = "Human Resources", loc = "Chicago" }
dept4 = { deptno = 40, dname = "Finance", loc = "Houston" }
dept5 = { deptno = 50, dname = "IT", loc = "San Francisco" }

employee1 = { ename = "John Doe", sal = 700, dept = dept2 }
employee2 = { ename = "Jane Smith", sal = 500, dept = dept1 }
employee3 = { ename = "Tom Johnson", sal = 1800, dept = dept3 }
employee4 = { ename = "Sarah Lee", sal = 3000, dept = dept5 }
employee5 = { ename = "Mark Brown", sal = 2500, dept = dept4 }
employee6 = { ename = "Alex Wong", sal = 3200, dept = dept5 }
employee7 = { ename = "Emily Chen", sal = 1900, dept = dept3 }
employee8 = { ename = "Mike Davis", sal = 1700, dept = dept2 }
employee9 = { ename = "Lisa Kim", sal = 2100, dept = dept4 }
employee10 = { ename = "Kevin Patel", sal = 3300, dept = dept1 }
employee11 = { ename = "David Lee", sal = 2400, dept = dept2 }
employee12 = { ename = "Karen Brown", sal = 900, dept = dept1 }
employee13 = { ename = "Steven Kim", sal = 2000, dept = dept3 }
employee14 = { ename = "Jennifer Lee", sal = 4200, dept = dept5 }
employee15 = { ename = "Chris Johnson", sal = 1900, dept = dept4 }

sal_cat1 = { min = 0, max = 1000, category = 1 }
sal_cat2 = { min = 1001, max = 2000, category = 2 }
sal_cat3 = { min = 2001, max = 3000, category = 3 }
sal_cat4 = { min = 3001, max = 4000, category = 4 }

employees = [employee1, employee2, employee3, employee4, employee5, employee6, employee7, employee8, employee9, employee10, employee11, employee12, employee13, employee14, employee15]

employeesFirst = [employee1, employee2, employee3, employee4, employee5]
employeesSecond = [employee6, employee7, employee8, employee9, employee10]
employeesThird = [employee11, employee12,employee13,employee14, employee15]

departments = [dept1, dept2, dept3, dept4, dept5]
sal_cat = [sal_cat1, sal_cat2, sal_cat3, sal_cat4]

/*
 1. Write an instance +++ for employee
	where ename is the concatenation of 2 enames separated by white space, 
	sal is the sum of 2 salary, and 
	dept is the department of employee haviing greater salary.

*/

instance +++ Employee
where 
     (+++) employee1 employee2 = { ename = ( employee1.ename +++ " " +++ employee2.ename )
                                  , sal = (employee1.sal + employee2.sal) 
                                  , dept = ( greaterSalary employee1 employee2 )  }
     
greaterSalary :: Employee Employee -> Department 
greaterSalary first second
| first.sal > second.sal = first.dept
| first.sal < second.sal = second.dept
=  abort "SALARIES ARE SAME"


//Start = employee1 +++ employee2

/****************************************************************************************************************************************************/

:: Dictionary a b :== [(a,b)]

dict1 :: Dictionary String Int
dict1 =[("first",3),("second",4),("third",2)]

/*
 2. Given an abstract data type ADT called Dictionary with String as key and Int as value,

	Write a function for insertion which takes 2 parameter, a dictionary of (String,Int), and the element (key::String,value::Int).
	If the key already existed, then add the value into the existing element,
	if the key doesn't exist yet, then add that element (key::String,value::Int) into the dictionary.

	Hint: you can wait until next practice if you cannot understand ADT.
*/

insert :: (Dictionary String Int) (String,Int) -> (Dictionary String Int)
insert [] (k,v) = [(k,v)]
insert [(x,y):xs] (k,v)
|x == k = [(x,(y+v)):xs]
= [(x,y)] ++ insert xs (k,v)

Start = insert dict1 ("first", 5) // [("first",8),("second",4),("third",2)]
//Start = insert [] ("third", 2) // [("third",2)]
//Start = insert (insert (insert [] ("first", 3)) ("second", 4)) ("third", 2) // [("first",3),("second",4),("third",2)]

/****************************************************************************************************************************************************/

:: Operation a = PLUS a a | MINUS a a | MULTI a a | DIV a a

/*
 3. Given a list of Operation of generic type, return its result.
 	For example: if it is (PLUS x y), then calculate the result x + y
 				 if it is (MINUS x y), then calculate x - y
 				 and so on.
*/


calculateOperations :: [(Operation a)] -> [a] | +,-,*,/ a
calculateOperations [] = []
calculateOperations [(PLUS x y):xs] = [ x + y ] ++ calculateOperations xs
calculateOperations [(MINUS x y):xs] = [ x - y ] ++ calculateOperations xs
calculateOperations [(MULTI x y):xs] = [ x * y ] ++ calculateOperations xs
calculateOperations [(DIV x y):xs] = [ x / y ] ++ calculateOperations xs

//Start = calculateOperations [(PLUS 2 3), (MINUS 3 2), (MULTI 3 4), (DIV 6 2)] // [5,1,12,3]
//Start = calculateOperations [(PLUS -2 -3), (MINUS 2 3), (MULTI 0 2)] // [-5,-1,0]




