module hw6_smallest_age_and_its_index
import StdEnv

/*
	1. Given a list of tuple (String, Int), name and age, find the name which has the smallest age.
	In case of empty list, return empty string, "". In case of multiple smallest, return any name that has smallest age.
	
	The input is guaranteed that all the names are distinct, there is no duplicate name, ("a", 12) and ("a", 15), in the same list.
*/

smallestAge :: [(String, Int)] -> String
smallestAge list = search list (snd (hd list)) ("")
where 
      search [] minAge name = name
      search [(a,b):xs] minAge name
      |b <= minAge = search xs b a
      = search xs minAge name

Start = smallestAge [("a", 5),("b", 1),("c",7),("d", 1),("e", 4)] // "d"
//Start = smallestAge [("a",1),("b",1),("c",1)] // "c"
//Start = smallestAge [("a",1)] // "a"
//Start = smallestAge [] // ""

/*
	2. Return the index of the tuple which has the smallest age (similar to question 1).
	In case of empty list return -1. Indexing starts from 0.
*/


indexing :: [(String, Int)] -> [(String, Int , Int)]
indexing list = [(x,y,z)\\(x,y)<-list & z<-[0..( (length list) - 1 )] ]




smallestAgeIndex :: [(String, Int)] -> Int
smallestAgeIndex [] = -1
smallestAgeIndex list = search (indexing list) (snd (hd list)) (0) 
where 
      search [] minAge index = index 
      search [(a,b,c):xs] minAge index
      |b <= minAge = search xs b c
      = search xs minAge index


//Start = smallestAgeIndex [("a", 5),("b", 1),("c",7),("d", 1),("e", 4)] // 3
//Start = smallestAgeIndex [("a",1),("b",1),("c",1)] // 2
//Start = smallestAgeIndex [("a",1)] // 0
//Start = smallestAgeIndex [] // -1
