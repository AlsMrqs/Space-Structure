module Main (main) where

import qualified Control.Concurrent as Concurrent
import qualified Control.Concurrent.MVar as MVar

-- Graphics
import qualified Renderer
import qualified Launcher
import qualified Space

import qualified Input.Mouse as Mouse

main :: IO ()
main = do 
    mouseMVar <- MVar.newMVar (Mouse.Mouse Mouse.Off)
    tid <- Concurrent.forkIO (telemetry mouseMVar)
    Launcher.start mouseMVar

telemetry :: (Show a) => MVar.MVar a -> IO ()
telemetry mvar = do
    MVar.readMVar mvar >>= print
    Concurrent.threadDelay 10000
    telemetry mvar

