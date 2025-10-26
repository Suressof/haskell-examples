data Product
    = Book { title :: String, author :: String }
    | Video { title :: String }
    | CD { title :: String, artist :: String, tracks :: Int }
    deriving (Show, Eq)

-- Функция, возвращающая список авторов книг
bookAuthors :: [Product] -> [String]
bookAuthors [] = []
bookAuthors (Book _ a : xs) = a : bookAuthors xs     -- если это книга, берём автора
bookAuthors (_ : xs) = bookAuthors xs                -- иначе пропускаем

book1, video1, cd1 :: Product
book1 = Book "Гарри Поттер" "Дж. К. Роулинг"
video1 = Video "Титаник"
cd1 = CD "Thriller" "Michael Jackson" 9

main :: IO ()
main = do
    let products = [book1, video1, cd1]
    putStrLn "Авторы книг:"
    {- 
        Haskell показывает products в виде кодов \1043 и т.д.(это десятичные Unicode-коды символов)
        Чтобы увидеть настоящие русские буквы, использую putStrLn вместо print
    -}
    mapM_ putStrLn (bookAuthors products)
