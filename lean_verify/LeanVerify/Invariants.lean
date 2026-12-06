import LeanVerify.Transitions
namespace LeanVerify
def telematix_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= telematix_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
