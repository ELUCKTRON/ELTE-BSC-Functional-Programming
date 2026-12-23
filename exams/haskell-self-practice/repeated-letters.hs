word :: String
word = "helloooo"

spliter :: String -> [Char]
spliter list = [x | x <- list, length (filter ( == x ) list ) > 2]


main :: IO ()
main = print (spliter word)
