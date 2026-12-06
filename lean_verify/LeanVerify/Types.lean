-- Grounded in somnia-risk-engine-ai (contracts/SOMRISKProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_risk_engine_aiUnitCostWei : Nat := 100000
def somnia_risk_engine_aiMaxCap : Nat := 10000
def somnia_risk_engine_aiDecimals : Nat := 9
inductive SomniaRiskEngineAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
