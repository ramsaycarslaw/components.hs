{-# LANGUAGE OverloadedStrings #-}

module Main where

import MyLib (app)
import Network.Wai.Test (runSession, defaultRequest, srequest, SRequest(..), simpleBody, simpleStatus)
import Network.HTTP.Types (status200)
import Test.Hspec

main :: IO ()
main = hspec $ do
  describe "MyLib.app" $ do
    it "responds with 200 and the correct body" $ do
      let req = SRequest defaultRequest ""
      resp <- runSession (srequest req) app
      simpleStatus resp `shouldBe` status200
      simpleBody resp `shouldBe` "Hello from MyLib!"
