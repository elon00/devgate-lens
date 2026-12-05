import LeanVerify.Correctness
namespace LeanVerify
def devgate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (devgate_lensMint devgate_lensInit 2 (2 * devgate_lensUnitCostWei)).isSome = true := by decide
example : devgate_lensMint { devgate_lensInit with locked := 2 } 1 devgate_lensUnitCostWei = none := by decide
example : devgate_lensAcceptOwner devgate_lensInit 0 = none := by decide
end LeanVerify
