import LeanVerify.Invariants
namespace LeanVerify
theorem ari_juels_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ari_juels_aiMint st amt val = none := by
  simp [ari_juels_aiMint, hLock]

theorem ari_juels_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ari_juels_aiUnitCostWei) : ari_juels_aiMint st amt val = none := by
  unfold ari_juels_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ari_juels_ai_zero_owner_rejected (st : ContractState) :
    ari_juels_aiAcceptOwner st 0 = none := by
  simp [ari_juels_aiAcceptOwner]
end LeanVerify
