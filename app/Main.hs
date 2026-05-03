{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeOperators     #-}

module Main where

import           Control.Monad.Reader     (runReaderT)
import           Data.Maybe               (fromMaybe)
import           Data.Proxy               (Proxy(..))
import           Data.Text                (Text)
import           Data.Time.Clock          (getCurrentTime)
import           Network.Wai.Handler.Warp (run)
import           Servant
import           Api                      (API, server)
import           Git                      (getCommitSHA)
import           Types                    (Env(..))

main :: IO ()
main = do
  start <- getCurrentTime
  msha  <- getCommitSHA
  let sha :: Text
      sha = fromMaybe "unknown" msha
  let env = Env start sha
  let api = Proxy :: Proxy API
  let nt  = \m -> runReaderT m env
  let app = serve api $ hoistServer api nt server
  putStrLn "Server listening on port 8080"
  run 8080 app
