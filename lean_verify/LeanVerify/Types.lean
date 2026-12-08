-- Grounded in qmoosa-deep-tech-ai-quantum-platform (contracts/QMoosaQuantumSentinel.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_deep_tech_ai_quantum_platformUnitCostWei : Nat := 100000
def qmoosa_deep_tech_ai_quantum_platformMaxCap : Nat := 10000
def qmoosa_deep_tech_ai_quantum_platformDecimals : Nat := 9
inductive QmoosaDeepTechAiQuantumPlatformErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
