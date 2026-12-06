import LeanVerify.Correctness
namespace LeanVerify
def somnia_risk_engine_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_risk_engine_aiMint somnia_risk_engine_aiInit 2 (2 * somnia_risk_engine_aiUnitCostWei)).isSome = true := by decide
example : somnia_risk_engine_aiMint { somnia_risk_engine_aiInit with locked := 2 } 1 somnia_risk_engine_aiUnitCostWei = none := by decide
example : somnia_risk_engine_aiAcceptOwner somnia_risk_engine_aiInit 0 = none := by decide
end LeanVerify
