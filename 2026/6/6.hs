{-# LANGUAGE ViewPatterns #-}

module Main where

import Data.Graph.Inductive.Basic
import Data.Graph.Inductive.Graph
import Data.Graph.Inductive.Query
import Data.Graph.Inductive.PatriciaTree (Gr)
import Data.List.Split
import Data.List
import Debug.Trace
import Data.Maybe

parse :: String -> Gr () ()
parse input =
  let edges = concatMap parseLine (lines input)
      nodes = nub (concatMap (\ (a, b) -> [a, b]) edges)
   in undir (mkUGraph nodes edges)
  where
    parseLine line =
      let [read -> id, to] = splitOn "-" line
          to_ids = map read (splitOn "," to)
       in [(id, to_id) | to_id <- to_ids]

part1 :: Gr () () -> Node
part1 (labNodes -> [(n, ())]) = n
part1 graph = part1 (delNodes [ n | n <- nodes graph, indeg graph n < 4 ] graph)

manhattan :: (Int, Int) -> (Int, Int) -> Int
manhattan (x1, y1) (x2, y2) = abs (x1 - x2) + abs (y1 - y2)

part2 :: Gr () () -> List (Int, Int)
part2 g =
  let p1 = (47, 30) ; p2 = (29, 59) ; p3 = (56, 35) in
  let d1 = esp 1 2026 g ; d2 = esp 2 2026 g ; d3 = esp 3 2026 g in
  [ p
  | x <- [-100 .. 100], y <- [-100 .. 100]
  , let p = (x, y)
  , manhattan p p1 == length d1 - 1
  , manhattan p p2 == length d2 - 1
  , manhattan p p3 == length d3 - 1
  ]

getGraph :: IO (Gr () ())
getGraph = parse <$> readFile "input.txt" 

main :: IO ()
main = do
  graph <- getGraph
  print $ part1 graph
  print $ part2 graph