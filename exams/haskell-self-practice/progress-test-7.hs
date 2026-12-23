-- PT7
-- Define a University data type
data University = Elte | Corvinus | BME deriving (Show, Eq)

-- Define a Student data type with fields for studentId, university, and grades
data Student = Student { studentId :: Int
                       , uni :: University
                       , grades :: [Int]
                       } deriving (Show)

-- List of students (the array of students)
arrSt :: [Student]
arrSt = [ Student { studentId = 1, uni = Elte, grades = [4, 3, 5, 2, 1, 5] },  -- Failed 1 subject
          Student { studentId = 2, uni = BME, grades = [1, 2, 3, 5, 1] },      -- Failed 2 subjects
          Student { studentId = 3, uni = Corvinus, grades = [2, 3, 5] },       -- Nothing failed
          Student { studentId = 4, uni = BME, grades = [] },                   -- Nothing failed
          Student { studentId = 5, uni = Elte, grades = [1, 2, 3, 1, 1] },     -- Failed 3 subjects
          Student { studentId = 6, uni = Corvinus, grades = [1] }              -- Failed 1 subject
        ]

-- Function to get the IDs of students who have failed at least 2 subjects
whoFailed :: [Student] -> [Int]
whoFailed students = [ sid | student <- students,
                             let sid = studentId student,
                             length (filter (== 1) (grades student)) >= 2 ]

-- Main function to test the code
main :: IO ()
main = do
    -- Testing whoFailed
    print $ whoFailed arrSt   -- Expected Output: [2, 5]
