import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_derivatives_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_derivatives_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
