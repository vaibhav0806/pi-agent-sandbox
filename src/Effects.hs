{-# LANGUAGE FlexibleInstances #-}

module Effects
  ( MonadVersion(..)
  ) where

import           Control.Lens          (view)
import           Control.Monad.IO.Class (liftIO)
import           Control.Monad.Reader  (ReaderT)
import           Data.Text             (Text)
import           Data.Time.Clock       (diffUTCTime, getCurrentTime)
import           Servant.Server        (Handler)
import           Types                 (Env, envCommitSHA, envStartTime)

-- | Effect abstraction for version metadata.
class Monad m => MonadVersion m where
  currentCommit :: m Text
  currentUptime :: m Double

instance MonadVersion (ReaderT Env Handler) where
  currentCommit = view envCommitSHA
  currentUptime = do
    start <- view envStartTime
    now   <- liftIO getCurrentTime
    pure . realToFrac $ diffUTCTime now start
