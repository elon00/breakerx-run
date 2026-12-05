import LeanVerify.Transitions
namespace LeanVerify
def breakerx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= breakerx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
