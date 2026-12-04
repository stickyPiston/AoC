module Main where

import Data.List
import Data.List.Split
import Data.Maybe
import Data.Monoid

data Colour = R | O | Y | G | B | V | Q | C deriving (Eq)
type Barcode = List Colour

instance Semigroup Colour where
  Q <> c = c ; c <> Q = c
  a <> b = if a == b then a else C

instance Monoid Colour where
  mempty = Q

isValidLength :: Barcode -> Int -> Bool
isValidLength code k = C `notElem` fmap mconcat (transpose (chunksOf k code))

shortestIntructionLength :: Barcode -> Int
shortestIntructionLength code = fromJust $ find (isValidLength code) [1 ..]

parse :: String -> List Barcode
parse = fmap (fmap parseChar) . lines
  where
    parseChar 'r' = R ; parseChar 'o' = O ; parseChar 'y' = Y
    parseChar 'g' = G ; parseChar 'b' = B ; parseChar 'v' = V
    parseChar '?' = Q

main :: IO ()
main = do
  input <- parse <$> readFile "input.txt"
  let part1 = sum (map shortestIntructionLength input)
  let part2 = shortestIntructionLength (concat input)
  putStrLn $ "Part 1: " <> show part1
  putStrLn $ "Part 2: " <> show part2