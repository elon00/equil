import LeanVerify.Transitions
namespace LeanVerify
def equilSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= equilMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
