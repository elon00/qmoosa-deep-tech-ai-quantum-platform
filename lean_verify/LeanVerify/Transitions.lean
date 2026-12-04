import LeanVerify.State
namespace LeanVerify
def qmoosa_deep_tech_ai_quantum_platformMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * qmoosa_deep_tech_ai_quantum_platformUnitCostWei then none
  else if st.totalSupply + amount > qmoosa_deep_tech_ai_quantum_platformMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def qmoosa_deep_tech_ai_quantum_platformAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
