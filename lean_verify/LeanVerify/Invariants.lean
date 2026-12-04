import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_deep_tech_ai_quantum_platformSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_deep_tech_ai_quantum_platformMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
