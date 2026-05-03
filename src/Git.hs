{-# LANGUAGE OverloadedStrings #-}

module Git
  ( getCommitSHA
  ) where

import           Data.Text      (Text, pack, strip)
import           System.Exit    (ExitCode(..))
import           System.Process (readProcessWithExitCode)

-- | Attempt to retrieve the current Git commit SHA.
getCommitSHA :: IO (Maybe Text)
getCommitSHA = do
  (ec, out, _err) <- readProcessWithExitCode "git" ["rev-parse", "HEAD"] ""
  pure $ case ec of
    ExitSuccess -> Just (strip (pack out))
    _           -> Nothing
