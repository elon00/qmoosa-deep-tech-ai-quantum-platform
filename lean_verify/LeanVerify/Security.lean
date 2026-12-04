import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_deep_tech_ai_quantum_platform_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_deep_tech_ai_quantum_platformMint st amt val = none := by
  simp [qmoosa_deep_tech_ai_quantum_platformMint, hLock]

theorem qmoosa_deep_tech_ai_quantum_platform_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_deep_tech_ai_quantum_platformUnitCostWei) : qmoosa_deep_tech_ai_quantum_platformMint st amt val = none := by
  unfold qmoosa_deep_tech_ai_quantum_platformMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_deep_tech_ai_quantum_platform_zero_owner_rejected (st : ContractState) :
    qmoosa_deep_tech_ai_quantum_platformAcceptOwner st 0 = none := by
  simp [qmoosa_deep_tech_ai_quantum_platformAcceptOwner]
end LeanVerify
