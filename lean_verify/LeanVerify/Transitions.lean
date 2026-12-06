import LeanVerify.State
namespace LeanVerify
def hadron_collider_stress_testMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * hadron_collider_stress_testUnitCostWei then none
  else if st.totalSupply + amount > hadron_collider_stress_testMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def hadron_collider_stress_testAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
