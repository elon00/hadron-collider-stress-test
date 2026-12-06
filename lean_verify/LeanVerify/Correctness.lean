import LeanVerify.Security
namespace LeanVerify
theorem hadron_collider_stress_test_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hadron_collider_stress_testMint st amt val = some st') :
    st'.totalSupply <= hadron_collider_stress_testMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hadron_collider_stress_testMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hadron_collider_stress_test_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hadron_collider_stress_testMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hadron_collider_stress_testMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
