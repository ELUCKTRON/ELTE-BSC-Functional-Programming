module hw5_sum_tuples_and_even_numbers_in_matrix
import StdEnv

/*
 1. Given 2-D list of tuple (Int, Int), return the tuple (Int,Int), 
	where the first Int represents the summation of all the first Int in all tuples, and
 	      the second Int represents the summation of all the second Int in all tuples. 
*/




sumTupleList :: [[(Int,Int)]] -> (Int, Int)
sumTupleList tuplist = ( sum [fst y \\ y <-(flatten (tuplist)) ] , sum [snd r \\ r <-(flatten (tuplist)) ] )

//Start = sumTupleList [[(7,6),(-5,8),(4,-3)],[(5,-8)],[(-2,3),(0,6),(7,5),(9,5)]] // (25,22)
//Start = sumTupleList [[],[]] // (0,0)
//Start = sumTupleList [[(-1,-4),(-5,-3)],[],[(1,0)]] // (-5, -7)
//Start = sumTupleList [] // (0,0)

/*
 2. A matrix is give, 
    traverse all the even numbers by creating a list of 3 elements tuple (value, row index, column index).
	Indexing is 0-based indexing, meaning: the index of the first element is 0.
*/

traverseMatrix :: [[Int]] -> [(Int, Int, Int)]
traverseMatrix matrix = [(value,row,column) \\ row <-[0..((length matrix)-1)] , column <-[0..(length (matrix!!row)-1)] , value<-[(matrix!!row)!!column] | isEven value ]

                        


//Start = traverseMatrix [[5,7,4,2],[0,-1,8],[-4,9,0,8],[7,9,1,-1]] // [(4,0,2),(2,0,3),(0,1,0),(8,1,2),(-4,2,0),(0,2,2),(8,2,3)]
//Start = traverseMatrix [[],[8,4,2]] // [(8,1,0),(4,1,1),(2,1,2)]
//Start = traverseMatrix [] // []
Start = traverseMatrix [[-3,-5,-5,-3],[-5,-2,0]] // [(-2,1,1),(0,1,2)]


