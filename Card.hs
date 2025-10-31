data Suit = Hearts | Diamonds | Clubs | Spades
    deriving (Eq, Show)

data Rank = Minor Int | Jack | Queen | King | Ace
    deriving (Eq, Show)

data Card = Card { suit :: Suit, rank :: Rank }
    deriving (Eq, Show)

isMinor :: Card -> Bool
isMinor card = case rank card of
    Minor _ -> True
    _       -> False

card1 = Card Hearts (Minor 7)    -- 7 червей
card2 = Card Spades King         -- король пик

main :: IO ()
main = do
    print (isMinor card1)  -- True (числовая карта)
    print (isMinor card2)  -- False (фигурная карта)