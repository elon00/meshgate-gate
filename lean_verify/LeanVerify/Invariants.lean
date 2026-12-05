import LeanVerify.Transitions
namespace LeanVerify
def meshgate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meshgate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
