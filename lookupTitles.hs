data Product
    = Book { title :: String, author :: String }
    | Video { title :: String }
    | CD { title :: String, artist :: String, tracks :: Int }
    deriving (Show, Eq)

-- Поиск одного товара
lookupTitle :: String -> [Product] -> Maybe Product
lookupTitle _ [] = Nothing
lookupTitle name (p:ps)
    | title p == name = Just p
    | otherwise       = lookupTitle name ps

-- Поиск нескольких товаров по списку названий
{-
    Это list comprehension, то есть выражение, 
    которое строит новый список по определённому шаблону и условиям.
-}
lookupTitles :: [String] -> [Product] -> [Product]
lookupTitles names products =
    [p | name <- names, Just p <- [lookupTitle name products]]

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
        names = ["Thriller", "Титаник", "Неизвестная книга"]
        found = lookupTitles names products
    putStrLn "Найденные товары:"
    mapM_ (putStrLn . showProduct) found
