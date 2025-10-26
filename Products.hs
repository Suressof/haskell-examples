data Product
    = Book { title :: String, author :: String }        
    | Video { title :: String }                         
    | CD { title :: String, artist :: String, tracks :: Int }  
    deriving (Show, Eq)

book1 :: Product
book1 = Book { title = "Гарри Поттер", author = "Дж. К. Роулинг" }

video1 :: Product
video1 = Video { title = "Титаник" }

cd1 :: Product
cd1 = CD { title = "Thriller", artist = "Michael Jackson", tracks = 9 }

-- Функция для отображения информации о товаре
productInfo :: Product -> String
productInfo (Book t a)   = "Книга: " ++ t ++ ", Автор: " ++ a
productInfo (Video t)    = "Видеокассета: " ++ t
productInfo (CD t ar n)  = "CD: " ++ t ++ ", Исполнитель: " ++ ar ++ ", Композиций: " ++ show n

main :: IO ()
main = do
    putStrLn $ productInfo book1
    putStrLn $ productInfo video1
    putStrLn $ productInfo cd1
