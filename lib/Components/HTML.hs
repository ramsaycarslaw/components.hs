module Components.HTML
  ( div_, button_, text, renderPage
  , tag, tagAttr
  ) where

import Components.Core (Component(..), ComponentM(..), tell, runComponent, text)
import Control.Monad.Writer (Writer, execWriter)

-- lift Writer into ComponentM
liftWriter :: Writer String a -> ComponentM msg a
liftWriter = ComponentM

-- generic tag
tag :: String -> [Component msg] -> Component msg
tag name children = Component $ do
  tell $ "<" ++ name ++ ">"
  mapM_ (\c -> liftWriter $ unComponentM $ runComponent c) children
  tell $ "</" ++ name ++ ">"

-- tag with attributes
tagAttr :: String -> [(String, String)] -> [Component msg] -> Component msg
tagAttr name attrs children = Component $ do
  let attrStr = concatMap (\(k,v) -> " " ++ k ++ "=\"" ++ v ++ "\"") attrs
  tell $ "<" ++ name ++ attrStr ++ ">"
  mapM_ (\c -> liftWriter $ unComponentM $ runComponent c) children
  tell $ "</" ++ name ++ ">"

div_ :: [Component msg] -> Component msg
div_ = tag "div"

button_ :: [(String,String)] -> [Component msg] -> Component msg
button_ = tagAttr "button"

-- render page
renderPage :: Component msg -> String
renderPage c = "<!DOCTYPE html>" ++ execWriter (unComponentM $ runComponent c)
