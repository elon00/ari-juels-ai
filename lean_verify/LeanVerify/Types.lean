-- Grounded in ari-juels-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ari_juels_aiUnitCostWei : Nat := 1
def ari_juels_aiMaxCap : Nat := 10000
def ari_juels_aiDecimals : Nat := 9
inductive AriJuelsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
