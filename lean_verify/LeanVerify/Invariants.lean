import LeanVerify.Transitions
namespace LeanVerify
def somnia_risk_engine_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_risk_engine_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
