module Input.Mouse where

import qualified Graphics.Rendering.OpenGL as OpenGL
import qualified Graphics.UI.GLUT as GLUT

import qualified Control.Concurrent.MVar as MVar   

data Click = On GLUT.GLint GLUT.GLint 
           | Off -- todo: change with mouse unclick
           deriving Show
 
data Mouse = Mouse { click :: Click } deriving Show
 
update :: GLUT.Position -> Mouse -> Mouse
update (GLUT.Position x y) m = m { click = On x y }

 -- {Down Coord}
coordUnderClick :: MVar.MVar Mouse -> GLUT.Position -> IO ()
coordUnderClick mvar pos = MVar.modifyMVar_ mvar (return . update pos)

 -- {Button State Position}
clickState :: MVar.MVar Mouse -> GLUT.MouseButton -> GLUT.KeyState -> GLUT.Position -> IO ()
clickState mvar but sta pos = do
    putStrLn ("Button: "++(show but))
    putStrLn ("State: "++(show sta))
    putStrLn ("Position: "++(show pos))

-- Mouse
-- Button -- State -- Position
-- Down Position 

-- GLUT.MouseButton
-- GLUT.KeyState
-- GLUT.Position GLUT.GLint GLUT.GLint

