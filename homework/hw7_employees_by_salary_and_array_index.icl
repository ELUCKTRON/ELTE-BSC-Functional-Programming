module hw7_employees_by_salary_and_array_index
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
 1. Given the list of Employee, 
	return the list of employee'name (ename) whose salary has a category 3.

	You can use the variable declared above 'sal_cat3::SalaryCategory', 
	it is not necessarily to be passed through the parameter.
*/

employeeByCategory :: [Employee] -> [String]
employeeByCategory list = [ x.ename \\ x<-list | x.sal <= 3000 && x.sal > 2001 ]

Start = employeeByCategory employees // ["Sarah Lee","Mark Brown","Lisa Kim","David Lee"]
//Start = employeeByCategory employeesFirst // ["Sarah Lee","Mark Brown"]
//Start = employeeByCategory employeesSecond // ["Lisa Kim"]
//Start = employeeByCategory employeesThird // ["David Lee"]

/*
 2. Given an array of Int, remove any even number and
	return the array of tuple {(value::Int, index::Int)}
	where value is the elements of the array after removing any even number.
	
	Removing the even number comes first before the indexing, otherwise the result will be different.
*/
//removeEven :: {Int} -> {Int}
//removeEven {}={}
//removeEven {x:xs}
//|

arrayIndex :: {Int} -> {(Int,Int)}
arrayIndex array = { (y,z) \\ y<-: (removeEven array)  & z<-[1..(lengthArray array)] }

lengthArray :: {Int} -> Int
lengthArray arr = length [x \\ x <-: arr]

removeEven :: {Int} -> {Int}
removeEven array = { x \\ x<-:array | isOdd x }

// it works with different array , but when put it inside dont work for some reason
//arrayIndex :: {Int} -> {(Int,Int)}
//arrayIndex array = { (y,z) \\ y<-: ({ x \\ x<-:array | isOdd x })  & z<-[1..(length [x \\ x <-: array])] }
// why when using same functions but inside array comprehansion is not working idont get it :D

//Start = arrayIndex {5,-7,-8,4,9,3,-2,0} // {(5,1),(-7,2),(9,3),(3,4)}
//Start = arrayIndex {8,-4,2} // {}
//Start = arrayIndex {-7,5,-3,9} // {(-7,1),(5,2),(-3,3),(9,4)}
//Start = arrayIndex {} // {}