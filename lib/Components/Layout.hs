module Components.Layout (layout) where

import Components.Core
import Components.HTML

layout :: String -> Component () -> Component ()
layout titleText content = html_ $ do
  head_ $ title_ $ text titleText
  body_ $ do
    h1_ $ text titleText
    div_ content
