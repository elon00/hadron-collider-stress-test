import LeanVerify.Transitions
namespace LeanVerify
def hadron_collider_stress_testSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hadron_collider_stress_testMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
