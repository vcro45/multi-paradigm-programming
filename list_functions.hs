-- Part 1:

-- 1) myremoveduplicates

-- without pattern matching
myremoveduplicates :: Eq a => [a] -> [a]
myremoveduplicates xs
  | null xs              = []
  | elem (head xs) (tail xs) = myremoveduplicates (tail xs)
  | otherwise            = head xs : myremoveduplicates (tail xs)

-- with pattern matching (_pm)
myremoveduplicates_pm :: Eq a => [a] -> [a]
myremoveduplicates_pm [] = []
myremoveduplicates_pm (x:xs)
  | elem x xs  = myremoveduplicates_pm xs
  | otherwise  = x : myremoveduplicates_pm xs



-- 2) myintersection

-- without pattern matching
myintersection :: Eq a => [a] -> [a] -> [a]
myintersection xs ys
  | null xs          = []
  | elem (head xs) ys = head xs : myintersection (tail xs) ys
  | otherwise        = myintersection (tail xs) ys

-- with pattern matching (_pm)
myintersection_pm :: Eq a => [a] -> [a] -> [a]
myintersection_pm [] _ = []
myintersection_pm (x:xs) ys
  | elem x ys  = x : myintersection_pm xs ys
  | otherwise  = myintersection_pm xs ys


-- 3) mynthtail

-- without pattern matching
mynthtail :: Int -> [a] -> [a]
mynthtail n xs
  | n <= 0     = xs
  | null xs    = []
  | otherwise  = mynthtail (n - 1) (tail xs)

-- with pattern matching (_pm)
mynthtail_pm :: Int -> [a] -> [a]
mynthtail_pm n xs
  | n <= 0 = xs
mynthtail_pm _ [] = []
mynthtail_pm n (_:xs) = mynthtail_pm (n - 1) xs



-- 4) mylast

-- without pattern matching
mylast :: [a] -> [a]
mylast xs
  | null xs          = []
  | null (tail xs)   = [head xs]
  | otherwise        = mylast (tail xs)

-- with pattern matching (_pm)
mylast_pm :: [a] -> [a]
mylast_pm []     = []
mylast_pm (x:[]) = [x]
mylast_pm (_:xs) = mylast_pm xs



-- 5) myreverse

-- without pattern matching
myreverse :: [a] -> [a]
myreverse xs = myreverse_acc xs []
  where
    myreverse_acc :: [a] -> [a] -> [a]
    myreverse_acc ys acc
      | null ys    = acc
      | otherwise  = myreverse_acc (tail ys) (head ys : acc)

-- with pattern matching (_pm)
myreverse_pm :: [a] -> [a]
myreverse_pm xs = go xs []
  where
    go :: [a] -> [a] -> [a]
    go [] acc     = acc
    go (y:ys) acc = go ys (y:acc)



-- 6) myreplaceall

-- without pattern matching
myreplaceall :: Eq a => a -> a -> [a] -> [a]
myreplaceall new old xs
  | null xs                   = []
  | head xs == old            = new : myreplaceall new old (tail xs)
  | otherwise                 = head xs : myreplaceall new old (tail xs)

-- with pattern matching (_pm)
myreplaceall_pm :: Eq a => a -> a -> [a] -> [a]
myreplaceall_pm _ _ [] = []
myreplaceall_pm new old (x:xs)
  | x == old   = new : myreplaceall_pm new old xs
  | otherwise  = x   : myreplaceall_pm new old xs



-- 7) myordered

-- without pattern matching
myordered :: Ord a => [a] -> Bool
myordered xs
  | null xs            = True
  | null (tail xs)     = True
  | head xs <= head (tail xs) = myordered (tail xs)
  | otherwise          = False

-- with pattern matching (_pm)
myordered_pm :: Ord a => [a] -> Bool
myordered_pm []       = True
myordered_pm (_:[])   = True
myordered_pm (x:y:xs) = (x <= y) && myordered_pm (y:xs)



-- Part 2: Calculator functions
-- arithmetic operations

calc :: String -> Double -> Double -> Double
calc op x y
  | op == "add" = x + y
  | op == "sub" = x - y
  | op == "mul" = x * y
  | op == "div" = if y == 0 then 0 else x / y
  | op == "pow" = x ** y
  | otherwise   = 0


calc_pm :: String -> Double -> Double -> Double
calc_pm "add" x y = x + y
calc_pm "sub" x y = x - y
calc_pm "mul" x y = x * y
calc_pm "div" x y
  | y == 0    = 0
  | otherwise = x / y
calc_pm "pow" x y = x ** y
calc_pm _     _ _ = 0



-- Part 3: List operations using calc
-- Applies operations to adjacent pairs and running totals

listPairwise :: String -> [Double] -> [Double]
listPairwise _   []         = []
listPairwise _   [_]        = []
listPairwise op (x:y:rest)  = calc op x y : listPairwise op (y:rest)


runningTotal :: [Double] -> [Double]
runningTotal xs = go 0 xs
  where
    go :: Double -> [Double] -> [Double]
    go _   []     = []
    go acc (y:ys) =
      let acc' = calc "add" acc y
      in acc' : go acc' ys



-- Part 4: Operation tuples
-- Evaluates and filters operations stored as tuples

type Operation = (String, Double, Double)

evaluateOp :: Operation -> Double
evaluateOp (op, x, y) = calc op x y

evaluateAll :: [Operation] -> [Double]
evaluateAll []     = []
evaluateAll (o:os) = evaluateOp o : evaluateAll os

filterByResult :: (Double -> Bool) -> [Operation] -> [Operation]
filterByResult _ [] = []
filterByResult f (o:os)
  | f (evaluateOp o) = o : filterByResult f os
  | otherwise        = filterByResult f os




-- Part 5: Infinite lists with lazy evaluation
-- Generates infinite sequences of powers and factorials

-- powers: base, base^2, base^3, ...
powers :: Double -> [Double]
powers b = go b
  where
    go :: Double -> [Double]
    go x = x : go (calc "mul" x b)


-- factorials: 1!, 2!, 3!, 4!, ...
factorials :: [Double]
factorials = go 1 1
  where
    go :: Double -> Double -> [Double]
    go n acc =
      let acc' = calc "mul" acc n
      in acc' : go (calc "add" n 1) acc'


-- combineSeqs: applies op elementwise to two infinite lists
combineSeqs :: String -> [Double] -> [Double] -> [Double]
combineSeqs _  []     _      = []
combineSeqs _  _      []     = []
combineSeqs op (x:xs) (y:ys) = calc op x y : combineSeqs op xs ys
