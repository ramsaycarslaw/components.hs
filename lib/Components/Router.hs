module Components.Router
  ( Route(..)
  , parseRoute
  , renderRoute
  ) where

import Components.Core
import Components.HTML

data Route = Route String deriving (Eq, Show)

parseRoute :: String -> Route
parseRoute path = Route path

-- generic renderer stub
renderRoute :: Route -> Component msg
renderRoute _ = div_ [text "Page"]
