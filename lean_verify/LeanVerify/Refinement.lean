import LeanVerify.Correctness
namespace LeanVerify
def hadron_collider_stress_testInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hadron_collider_stress_testMint hadron_collider_stress_testInit 2 (2 * hadron_collider_stress_testUnitCostWei)).isSome = true := by decide
example : hadron_collider_stress_testMint { hadron_collider_stress_testInit with locked := 2 } 1 hadron_collider_stress_testUnitCostWei = none := by decide
example : hadron_collider_stress_testAcceptOwner hadron_collider_stress_testInit 0 = none := by decide
end LeanVerify
