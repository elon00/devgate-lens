-- Grounded in devgate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def devgate_lensUnitCostWei : Nat := 100000
def devgate_lensMaxCap : Nat := 10000
def devgate_lensDecimals : Nat := 18
inductive DevgateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
