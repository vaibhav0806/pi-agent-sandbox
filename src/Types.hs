{-# LANGUAGE DeriveGeneric   #-}
{-# LANGUAGE TemplateHaskell #-}

module Types
  ( VersionInfo(..)
  , commitSHA
  , uptimeInSeconds
  , Env(..)
  , envStartTime
  , envCommitSHA
  ) where

import           Control.Lens  (makeLenses)
import           Data.Aeson.TH (defaultOptions, deriveJSON, fieldLabelModifier)
import           Data.Text     (Text)
import           Data.Time.Clock (UTCTime)
import           GHC.Generics  (Generic)

-- | Response body for the @/version@ endpoint.
data VersionInfo = VersionInfo
  { _commitSHA       :: Text
  , _uptimeInSeconds :: Double
  } deriving (Eq, Show, Generic)

$(deriveJSON defaultOptions { fieldLabelModifier = drop 1 } ''VersionInfo)
makeLenses ''VersionInfo

-- | Read-only environment threaded through the handler stack.
data Env = Env
  { _envStartTime :: UTCTime
  , _envCommitSHA :: Text
  } deriving (Eq, Show)

makeLenses ''Env
