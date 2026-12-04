import LeanVerify.Transitions
namespace LeanVerify
def memxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= memxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
