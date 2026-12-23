module hw8_salary_categories_and_balanced_tree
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
 1. Employee record is given with 3 types, ename::String, sal::Int, dept::Department.
	Department record is given with 3 types, deptno::Int, dname::String, loc::String.

	Given a list of employees and a location of string, 
	
	return the list of tuple (ename::String, Int::category), 
	where ename is the name of employee who are working in that location, 
	and category is the salary category for that employee.
	
	If there is no salary category found for that employee, use -1.
	
	You can use the variable declared above 'sal_cat::[SalaryCategory]', 
	it is not necessarily to be passed through the parameter.
*/

categoryBySalary :: [SalaryCategory] Int -> Int
categoryBySalary [] var2 = -1
categoryBySalary [x:xs] var2
|x.min <= var2 && var2 <= x.max  = x.category
= categoryBySalary xs var2

//depfinder :: [Department] String -> String
//depfinder [] var = ""
//depfinder [x:xs] var
//|x.dname == var = x.loc
//= depfinder xs var

employeesByLocation :: [Employee] String -> [(String, Int)]
employeesByLocation list var = [( x.ename , categoryBySalary (sal_cat) (x.sal) ) \\ x <- list | (x.dept).loc == var  ]

//Start = depfinder departments "Sales"

Start = employeesByLocation employees "New York" // [("Jane Smith",1),("Kevin Patel",4),("Karen Brown",1)]
//Start = employeesByLocation employees "Los Angeles" // [("John Doe",1),("Mike Davis",2),("David Lee",3)]
//Start = employeesByLocation employees "San Francisco" // [("Sarah Lee",3),("Alex Wong",4),("Jennifer Lee",-1)]


/*
 2. Given a binary tree of type Int, check if every node is balanced.
 	balanced means that each node should have both Leaf Leaf as children or
 						each node should have both children as value.
 						
 	If there is a node with Leaf and value as children, then return False.
 	
 		 5
 	   /   \     => balanced
 	  L     L
 	  
 	     5
 	   /   \     => balanced
 	  4     5
 	  
 	     5
 	   /   \     => not balanced, should return false
 	  4     L
 	  
 	     5
 	   /   \     => not balanced, should return false
 	  L     4


 	       5
 	    /     \      => balanced
 	   4       6
 	 /   \   /   \   => balanced
 	L     L L     L
 	
 	every node inside tree is balanced, so true.
 	
 	       5
 	    /     \      => balanced
 	   4       6
 	 /   \   /   \   => the left subtree is being unbalanced
 	3     L L     L
 	
 	there is a node being unbalanced, so return false.
 	
 	HINT: 
 	you can try to use Tree pattern + recursion or 
 	use a function which takes a tree to check if both children are Leaf or both children are values and 
 	use the above function inside main function recursively to check all the nodes (left, right).

*/
:: Tree a = Node a (Tree a) (Tree a) 
          | Leaf

tree1 = Node 8 (Node 10 (Node 15 Leaf Leaf) (Node 7 Leaf Leaf)) (Node 3 (Node 5 Leaf Leaf) (Node 2 Leaf Leaf) )
tree2 = Node 8 (Node 10 (Node 15 Leaf Leaf) (Node 7 Leaf Leaf)) (Node 3 Leaf (Node 2 Leaf Leaf))
tree3 = Node 8 (Node 10 (Node 15 Leaf Leaf) (Node 7 Leaf Leaf)) Leaf
tree4 = Node 8 (Node 10 (Node 15 Leaf Leaf) (Node 7 Leaf Leaf)) (Node 3 Leaf Leaf)


balancedNodes :: (Tree Int) -> Bool
balancedNodes Leaf = True
balancedNodes (Node x l r)
| isLeaf l  && isLeaf r = True
| isLeaf l  || isLeaf r = False
=  balancedNodes l && balancedNodes r
//=  and[balancedNodes l , balancedNodes r]

isLeaf :: (Tree a) -> Bool
isLeaf Leaf = True
isLeaf _ = False


//Start = balancedNodes tree1 // True
//Start = balancedNodes tree2 // False
//Start = balancedNodes tree3 // False
//Start = balancedNodes tree4 // True

