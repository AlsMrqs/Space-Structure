module Launcher where

import qualified Graphics.Rendering.OpenGL as OpenGL
import qualified Graphics.UI.GLUT as GLUT
import qualified Control.Concurrent.MVar as MVar

import qualified Input.Mouse as Mouse
import qualified Utils.Builder
import qualified Renderer

start :: MVar.MVar Mouse.Mouse -> IO ()
start mouseMVar = do
    (progName,_) <- GLUT.getArgsAndInitialize
    (GLUT.$=) GLUT.initialWindowSize (GLUT.Size 600 600)
    _window <- GLUT.createWindow progName 
    -- [!] test --
    entity  <- Utils.Builder.generateEntity 20
    -- mouseMVar <- MVar.newMVar (Mouse.Mouse Mouse.Off)
    --------------
    -- [#] prototype --
    -- (Space :: MVar) [@] (Universe :: Domain) -- maybe Vector {?}
    -------------------
    ((GLUT.$=) GLUT.displayCallback . GLUT.addTimerCallback 120) 
        (Renderer.displayEntity entity)

    -- [!] Returns a {Delta} object {}
    -- Uses MVar to hook the return
    ((GLUT.$=) GLUT.motionCallback) (Just (Mouse.coordUnderClick mouseMVar))

    ((GLUT.$=) GLUT.mouseCallback) (Just (Mouse.clickState mouseMVar))

    GLUT.mainLoop


