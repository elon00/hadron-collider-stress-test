import LeanVerify.Invariants
namespace LeanVerify
theorem hadron_collider_stress_test_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hadron_collider_stress_testMint st amt val = none := by
  simp [hadron_collider_stress_testMint, hLock]

theorem hadron_collider_stress_test_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hadron_collider_stress_testUnitCostWei) : hadron_collider_stress_testMint st amt val = none := by
  unfold hadron_collider_stress_testMint
  simp [Nat.not_le_of_lt hUnder]

theorem hadron_collider_stress_test_zero_owner_rejected (st : ContractState) :
    hadron_collider_stress_testAcceptOwner st 0 = none := by
  simp [hadron_collider_stress_testAcceptOwner]
end LeanVerify
