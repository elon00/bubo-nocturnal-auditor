import LeanVerify.Transitions
namespace LeanVerify
def bubo_nocturnal_auditorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bubo_nocturnal_auditorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
