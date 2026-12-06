import LeanVerify.Transitions
namespace LeanVerify
def nemesis_slashing_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nemesis_slashing_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
