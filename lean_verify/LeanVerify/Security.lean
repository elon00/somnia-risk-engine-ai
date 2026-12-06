import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_risk_engine_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_risk_engine_aiMint st amt val = none := by
  simp [somnia_risk_engine_aiMint, hLock]

theorem somnia_risk_engine_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_risk_engine_aiUnitCostWei) : somnia_risk_engine_aiMint st amt val = none := by
  unfold somnia_risk_engine_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_risk_engine_ai_zero_owner_rejected (st : ContractState) :
    somnia_risk_engine_aiAcceptOwner st 0 = none := by
  simp [somnia_risk_engine_aiAcceptOwner]
end LeanVerify
