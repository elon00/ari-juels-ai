import LeanVerify.Transitions
namespace LeanVerify
def ari_juels_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ari_juels_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
