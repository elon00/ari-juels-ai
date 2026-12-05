import LeanVerify.Correctness
namespace LeanVerify
def ari_juels_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ari_juels_aiMint ari_juels_aiInit 2 (2 * ari_juels_aiUnitCostWei)).isSome = true := by decide
example : ari_juels_aiMint { ari_juels_aiInit with locked := 2 } 1 ari_juels_aiUnitCostWei = none := by decide
example : ari_juels_aiAcceptOwner ari_juels_aiInit 0 = none := by decide
end LeanVerify
