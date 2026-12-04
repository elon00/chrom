import LeanVerify.Transitions
namespace LeanVerify
def chromSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chromMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
