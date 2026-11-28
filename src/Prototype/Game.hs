module Prototype.Game where

import qualified Data.Map as Map

import qualified Structure.Graph as Graph
import qualified Space

data Blu = Blu1 | Blu2 | Blu3 | Blu4 deriving (Eq,Show)
data Red = Red1 | Red2 | Red3 | Red4 deriving (Eq,Show)

data Attributes = Attributes
    { maxLife    :: Integer
    , life       :: Double
    , energy     :: Double 
    , status     :: [String] -- [!] Status [@] GameMode
    , expression :: [String] -- [!] (Time,String)
    , position   :: Space.Point
    } deriving (Eq,Show)

-- [!] it allows necromancer (Vertex without soul<player>)
type Team a = Map.Map a (Graph.Vertex Attributes)

data Zeta = Zeta
    { blu :: Team Blu
    , red :: Team Red
    } deriving (Show)

basic :: Space.Point -> Attributes
basic = Attributes 3 3 6 [] [] 

-- startBlue :: Space.Point -> Team Blu
-- startBlue = 
--     [(b1,[b2])
--     ,(b2,[b3])
--     ,(b3,[b4])
--     ,(b4,[b5])]


