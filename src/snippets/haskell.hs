data Maybe a = Nothing | Just a

safeDiv :: Int -> Int -> Maybe Int
safeDiv _ 0 = Nothing
safeDiv x y = Just (x `div` y)

eval :: Maybe Int -> String
eval (Just n) = "Result: " ++ show n
eval Nothing  = "Division by zero"

main :: IO ()
main = putStrLn $ eval $ safeDiv 10 2
