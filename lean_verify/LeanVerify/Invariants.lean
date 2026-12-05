import LeanVerify.Transitions
namespace LeanVerify
def bazaarx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bazaarx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
