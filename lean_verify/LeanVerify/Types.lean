-- Grounded in hadron-collider-stress-test (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hadron_collider_stress_testUnitCostWei : Nat := 100000
def hadron_collider_stress_testMaxCap : Nat := 10000
def hadron_collider_stress_testDecimals : Nat := 18
inductive HadronColliderStressTestErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
