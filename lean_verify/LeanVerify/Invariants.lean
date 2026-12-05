import LeanVerify.Transitions
namespace LeanVerify
def lensgraph_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lensgraph_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
