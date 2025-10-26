data Product
    = Book { title :: String, author :: String }
    | Video { title :: String }
    | CD { title :: String, artist :: String, tracks :: Int }
    deriving (Show, Eq)

-- Функция, возвращающая название товара
getTitle :: Product -> String
getTitle (Book t _)   = t
getTitle (Video t)    = t
getTitle (CD t _ _)   = t

book1 :: Product
book1 = Book "Гарри Поттер" "Дж. К. Роулинг"

video1 :: Product
video1 = Video "Титаник"

cd1 :: Product
cd1 = CD "Thriller" "Michael Jackson" 9

main :: IO ()
main = do
    putStrLn $ "Название книги: " ++ getTitle book1
    putStrLn $ "Название видео: " ++ getTitle video1
    putStrLn $ "Название CD: " ++ getTitle cd1