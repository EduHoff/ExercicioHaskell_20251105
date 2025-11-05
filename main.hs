import System.Process (system)

countTotalChar :: [char] -> Int -> Int
countTotalChar [] acc = acc
countTotalChar (h:t) acc = countTotalChar t (acc + 1)


main :: IO()
main = do
    clear
    putStrLn "Digite alguma coisa: "
    putStr "||"
    txt <- getLine

    putStrLn ("Total de characteres: " ++ show (countTotalChar txt 0))
    


clear :: IO ()
clear = system "cls || clear" >> return ()