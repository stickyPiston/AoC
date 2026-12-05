{-# LANGUAGE BlockArguments #-}

module Main where

import Data.List
import Numeric
import Data.Graph
import Data.Tree
import Data.Array

data Instruction = A Int | R Char Char | M Int | D Int | Oct | Bksp

eval :: Int -> Instruction -> Int
eval m (A n) = n + m * 10
eval m (R n b) = read (fmap (\ c -> if c == n then b else c) (show m))
eval m (M n) = n * m
eval m (D n) = m `div` n
eval m Oct = read (showOct m "")
eval m Bksp = m `div` 10

input :: List Instruction
input = [R '0' '2', Bksp, A 4, Oct, R '1' '9', D 2, M 8, M 5, A 9]

graph :: Graph
graph = buildG (0, 9999)
  [ (n, m)
  | n <- [0 .. 9999]
  , i <- input
  , let m = eval n i
  , m <= 9999
  ]

walksFrom :: Graph -> Vertex -> Int -> List (List Vertex)
walksFrom g v 0 = [[v]]
walksFrom g v n = [ v : rest | next <- g ! v, rest <- walksFrom g next (n - 1) ]

part1, part2 :: Int
part1 = sum $ nub do
  depth <- [1 .. 3]
  concat (walksFrom graph 0 depth)
part2 = sum (reachable graph 0)

main :: IO ()
main = do
  putStrLn $ "Part 1: " <> show part1
  putStrLn $ "Part 2: " <> show part2
