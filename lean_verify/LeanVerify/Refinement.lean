import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_deep_tech_ai_quantum_platformInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_deep_tech_ai_quantum_platformMint qmoosa_deep_tech_ai_quantum_platformInit 2 (2 * qmoosa_deep_tech_ai_quantum_platformUnitCostWei)).isSome = true := by decide
example : qmoosa_deep_tech_ai_quantum_platformMint { qmoosa_deep_tech_ai_quantum_platformInit with locked := 2 } 1 qmoosa_deep_tech_ai_quantum_platformUnitCostWei = none := by decide
example : qmoosa_deep_tech_ai_quantum_platformAcceptOwner qmoosa_deep_tech_ai_quantum_platformInit 0 = none := by decide
end LeanVerify
