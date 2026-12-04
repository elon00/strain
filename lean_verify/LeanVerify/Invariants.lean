import LeanVerify.Transitions
namespace LeanVerify
def strainSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= strainMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
