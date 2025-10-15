{-# LANGUAGE GeneralizedNewtypeDeriving #-}

module Components.Core
  ( Component(..)
  , ComponentM(..)
  , runComponent
  , tell
  , text
  ) where

import Control.Monad.Writer

-- Component type
newtype Component msg = Component { runComponent :: ComponentM msg () }

-- ComponentM is a wrapper around Writer
newtype ComponentM msg a = ComponentM { unComponentM :: Writer String a }
  deriving (Functor, Applicative, Monad, MonadWriter String)

-- text content
text :: String -> Component msg
text s = Component $ tell s
