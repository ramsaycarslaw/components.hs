{-# LANGUAGE OverloadedStrings #-}

module Main where

import Network.Wai
import Network.Wai.Handler.Warp (run)
import Network.HTTP.Types (status200)
import qualified Data.ByteString.Lazy.Char8 as BL
import qualified Data.ByteString.Char8 as B
import Components.Core
import Components.HTML

import Data.IORef
import Control.Monad.IO.Class (liftIO)
import Data.Maybe (fromMaybe)

-- Counter state
data CounterState = CounterState { count :: Int } deriving (Show)

-- Actions the user can perform
data Action = Increment | Decrement | NoOp deriving (Show)

-- Helper to parse the action from the query string
parseAction :: [(B.ByteString, Maybe B.ByteString)] -> Action
parseAction query =
  case lookup "action" query of
    Just (Just "increment") -> Increment
    Just (Just "decrement") -> Decrement
    _                       -> NoOp

-- Update the state based on an action
updateState :: Action -> CounterState -> CounterState
updateState Increment cs = cs { count = count cs + 1 }
updateState Decrement cs = cs { count = count cs - 1 }
updateState NoOp      cs = cs

-- Counter view
counterView :: CounterState -> Component ()
counterView cs = div_
  [ text $ "Count: " ++ show (count cs)
  , tagAttr "a" [("href","/?action=increment"), ("class","button")] [button_ [] [text "+"]]
  , tagAttr "a" [("href","/?action=decrement"), ("class","button")] [button_ [] [text "-"]]
  ]

-- Layout wrapper
layout :: String -> Component () -> Component ()
layout title body = tag "html"
  [ tag "head"
      [ tag "title" [text title]
      , tag "style" [text "\
          \body { font-family: sans-serif; display: flex; flex-direction: column; align-items: center; justify-content: center; height: 100vh; margin: 0; background-color: #f7f7f7; }\n\
          \.button { text-decoration: none; margin: 0 10px; }\n\
          \button { padding: 10px 20px; font-size: 1.2rem; cursor: pointer; border: none; border-radius: 8px; background-color: #2196F3; color: white; transition: background-color 0.2s; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }\n\
          \button:hover { background-color: #1976D2; }\n\
          \div { font-size: 2rem; margin-bottom: 20px; padding: 10px; border: 1px solid #ccc; border-radius: 8px; background-color: white; box-shadow: 0 2px 4px rgba(0,0,0,0.05); }"]]
      ,
  tag "body" [body]
  ]
-- Home page
homePage :: CounterState -> Component ()
homePage cs = layout "Haskell Counter Example" (counterView cs)

app :: IORef CounterState -> Application
app stateRef req respond = liftIO $ do
  cs <- readIORef stateRef

  let action = parseAction (queryString req)

  newCs <- case action of
    NoOp -> return cs
    act  -> do
      let updatedCs = updateState act cs
      writeIORef stateRef updatedCs
      return updatedCs

  let body = BL.pack $ renderPage (homePage newCs)

  respond $ responseLBS status200 [("Content-Type","text/html; charset=utf-8")] body

main :: IO ()
main = do
  initialState <- newIORef CounterState { count = 0 }
  putStrLn "Starting server on http://localhost:8080/"
  run 8080 (app initialState)
