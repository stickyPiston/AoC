{-# LANGUAGE BlockArguments #-}

module Main where

import Data.List as L
import Data.Monoid
import Control.Monad
import Data.HashSet as HS

type Grid = HashSet Pos
type Pos = (Int, Int)

checkSquare :: Grid -> Pos -> Pos -> Sum Int
checkSquare grid (x, y) (dx, dy) =
  let (dx', dy') = (-dy, dx)
      points = [(x + dx, y + dy), (x + dx + dx', y + dy + dy'), (x + dx', y + dy')]
   in fromIntegral (fromEnum (all (`HS.member` grid) points))

checkTree :: Bool -> Grid -> Pos -> Sum Int
checkTree isPart1 grid (x, y) =
  let candidates = HS.filter (\ (o_x, o_y) -> o_x > x && if isPart1 then o_y == y else o_y <= y) grid
   in foldMap (checkSquare grid (x, y)) (HS.map (`sub` (x, y)) candidates)
  where sub (x, y) (x', y') = (x - x', y - y')

solve :: Bool -> Grid -> Sum Int
solve isPart1 grid = foldMap (checkTree isPart1 grid) grid

parse :: String -> Grid
parse input = HS.fromList do
  (line, y) <- zip (lines input) [0 ..]
  (char, x) <- zip line [0 ..]
  guard (char == '#')
  return (x, y)

main :: IO ()
main = do
  grid <- parse <$> readFile "input.txt"
  putStrLn $ "Part 1: " <> show (getSum (solve True grid))
  putStrLn $ "Part 2: " <> show (getSum (solve False grid))