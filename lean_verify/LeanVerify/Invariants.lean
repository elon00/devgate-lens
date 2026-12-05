import LeanVerify.Transitions
namespace LeanVerify
def devgate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= devgate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
