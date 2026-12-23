-- Define the University data type
data University = Elte | Corvinus | BME deriving (Show, Eq)

-- Define the Student data type
data Student = Student { studentId :: Int
                       , uni :: University
                       , grades :: [Int]
                       } deriving (Show)

-- Define the Eq instance for Student
instance Eq Student where
    stA == stB = studentId stA == studentId stB

-- Define the Ord instance for Student
instance Ord Student where
    compare stA stB
        | avGrade (grades stA) < avGrade (grades stB) && studentId stA < studentId stB = LT
        | avGrade (grades stA) == avGrade (grades stB) && studentId stA == studentId stB = EQ
        | otherwise = GT

-- Sample students for testing
stu1 = Student { studentId = 1, uni = Elte, grades = [4, 3, 5, 2, 1, 5] }   -- Avg: 3.33
stu2 = Student { studentId = 2, uni = BME, grades = [1, 2, 3, 5, 1] }       -- Avg: 2.4
stu3 = Student { studentId = 3, uni = Corvinus, grades = [2, 3, 5] }        -- Avg: 3.33
stu4 = Student { studentId = 4, uni = BME, grades = [] }                    -- Avg: 0.0
stu5 = Student { studentId = 5, uni = Elte, grades = [1, 2, 3, 1, 1] }      -- Avg: 1.6
stu6 = Student { studentId = 6, uni = Corvinus, grades = [1] }              -- Avg: 1.0

-- 1. Calculate the average of a list of grades
avGrade :: [Int] -> Double
avGrade [] = 0.0
avGrade list = fromIntegral (sum list) / fromIntegral (length list)

-- 2. Remove strings with an even ASCII summation
removeEvenStr :: [String] -> [String]
removeEvenStr list = [x | x <- list, (sum (map fromEnum x)) `mod` 2 /= 0]

-- Main function to test the code
main :: IO ()
main = do
    -- Testing the < operator for Student
    print $ stu2 < stu3  -- Expected: True
    print $ stu1 < stu2  -- Expected: False
    print $ stu1 < stu3  -- Expected: False
    print $ stu4 < stu5  -- Expected: True

    -- Testing removeEvenStr
    print $ removeEvenStr ["AppLE", "BaNAna", "ElEpHaNT"]  -- Expected: ["BaNAna", "ElEpHaNT"]
    print $ removeEvenStr [""]                             -- Expected: []
    print $ removeEvenStr []                               -- Expected: []
