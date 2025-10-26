-- Определяем тип данных Product
data Product
    = Book { title :: String, author :: String }
    | Video { title :: String }
    | CD { title :: String, artist :: String, tracks :: Int }
    deriving (Show, Eq)

-- Функция, возвращающая название одного товара
getTitle :: Product -> String
getTitle (Book t _)   = t
getTitle (Video t)    = t
getTitle (CD t _ _)   = t

-- Функция, возвращающая список названий всех товаров
getTitles :: [Product] -> [String]
getTitles products = map getTitle products

book1, video1, cd1 :: Product
book1 = Book "Гарри Поттер" "Дж. К. Роулинг"
video1 = Video "Титаник"
cd1 = CD "Thriller" "Michael Jackson" 9

-- mapM_ putStrLn печатает каждую строку из списка отдельно (в читаемом виде).
main :: IO ()
main = do
    let products = [book1, video1, cd1]
    putStrLn "Названия всех товаров:"
    mapM_ putStrLn (getTitles products)
