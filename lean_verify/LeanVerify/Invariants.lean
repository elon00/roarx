import LeanVerify.Transitions
namespace LeanVerify
def roarxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= roarxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
