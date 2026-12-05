import LeanVerify.Transitions
namespace LeanVerify
def fractionx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fractionx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
