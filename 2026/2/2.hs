module Main where

import Data.Map as M
import Data.List
import Debug.Trace

data Colour = R | V | B | G | Y | O
  deriving (Eq, Ord, Show)

parse :: Char -> Colour
parse 'r' = R ; parse 'o' = O
parse 'y' = Y ; parse 'g' = G
parse 'b' = B ; parse 'v' = V

eu_rem :: Int -> Int -> Int
eu_rem a b = let x = a `rem` b in
  if x < 0 then x + b else x

distanceFromTo :: Colour -> Colour -> Int
distanceFromTo c d = (help d - help c - 1) `eu_rem` 6 + 1
  where
    help R = 0 ; help O = 1 ; help Y = 2
    help G = 3 ; help B = 4 ; help V = 5

part1 :: List Colour -> Int
part1 input = sum $ zipWith distanceFromTo (R : input) input

main :: IO ()
main = do
  input <- fmap parse <$> readFile "input.txt"
  putStrLn $ "Part 1: " <> show (part1 input)
  putStrLn $ "Part 2: " <> show (part1 $ sort input)