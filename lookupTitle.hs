data Product
    = Book { title :: String, author :: String }
    | Video { title :: String }
    | CD { title :: String, artist :: String, tracks :: Int }
    deriving (Show, Eq)

-- Функция поиска товара по названию
lookupTitle :: String -> [Product] -> Maybe Product
lookupTitle _ [] = Nothing
lookupTitle name (p:ps)
    | title p == name = Just p
    | otherwise       = lookupTitle name ps

showProduct :: Product -> String
showProduct (Book t a)   = "Книга: " ++ t ++ " Автор: " ++ a
showProduct (Video t)    = "Видео: " ++ t
showProduct (CD t ar n)  = "CD: " ++ t ++ " Исполнитель: " ++ ar ++ ", Композиций: " ++ show n

book1, video1, cd1 :: Product
book1 = Book "Гарри Поттер" "Дж. К. Роулинг"
video1 = Video "Титаник"
cd1 = CD "Thriller" "Michael Jackson" 9

main :: IO ()
main = do

    let products = [book1, video1, cd1]
    putStrLn "Поиск товара по названию:"

    {- Использую case для того чтобы вывести правильную кодировку, так как позволяет разобрать результат:
        Just p → выводим showProduct p
        Nothing → пишем "Товар не найден" 
    -}
    case lookupTitle "Титаник" products of
    {
        Just p  -> putStrLn ("Найден: " ++ showProduct p); Nothing -> putStrLn "Товар не найден.";
    }

    case lookupTitle "Thriller" products of
    {
        Just p  -> putStrLn ("Найден: " ++ showProduct p); Nothing -> putStrLn "Товар не найден.";
    }

    case lookupTitle "Неизвестная книга" products of
    {
        Just p  -> putStrLn ("Найден: " ++ showProduct p); Nothing -> putStrLn "Товар не найден.";
    }