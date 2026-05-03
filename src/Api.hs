{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}

module Api
  ( API
  , server
  ) where

import           Control.Monad.Reader (ReaderT)
import           Effects              (MonadVersion(..))
import           Servant
import           Types                (Env, VersionInfo(..))

-- | REST API surface.
type API = "version" :> Get '[JSON] VersionInfo

-- | Business logic for the @/version@ endpoint.
versionHandler :: MonadVersion m => m VersionInfo
versionHandler = VersionInfo <$> currentCommit <*> currentUptime

-- | Server implementation harnessed in the 'ReaderT Env Handler' monad.
server :: ServerT API (ReaderT Env Handler)
server = versionHandler
