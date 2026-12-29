setfenv(1, VoiceOver)
Version = {}

local CLIENT_VERSION, BUILD, _, INTERFACE_VERSION = GetBuildInfo()

Version.Client                  = CLIENT_VERSION
Version.Build                   = BUILD
Version.Interface               = INTERFACE_VERSION or 0
-- Spoken targets legacy clients. Do not infer this from project IDs supplied by API shims.
Version.IsAnyLegacy             = true
Version.IsLegacyVanilla         = Version.Interface == 0 or nil
Version.IsLegacyBurningCrusade  = Version.Interface == 20400 or nil
Version.IsLegacyWrath           = Version.Interface == 30300 or nil
Version.IsAnyRetail             = nil
Version.IsRetailVanilla         = nil
Version.IsRetailBurningCrusade  = nil
Version.IsRetailWrath           = nil
Version.IsRetailMainline        = nil

function Version:IsBelowLegacyVersion(version)
    return self.Interface < version or nil
end
function Version:IsRetailOrAboveLegacyVersion(version)
    return self.Interface >= version or nil
end
