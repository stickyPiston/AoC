import Data.List as L
import Data.IntMap as IM

frequencies :: List Int -> IntMap Int
frequencies = L.foldr (\k acc -> IM.insertWith (+) k 1 acc) mempty

main :: IO ()
main = do
    ids <- (L.map read . lines) <$> readFile "input.txt"
    let freqs = L.map fst . sortOn snd . IM.toList . frequencies $ ids
    putStrLn $ "Part 1: " <> show (product . take 3 . reverse $ freqs)
    putStrLn $ "Part 2: " <> show (product . take 3 $ freqs)
