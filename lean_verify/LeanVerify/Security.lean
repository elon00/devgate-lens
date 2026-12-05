import LeanVerify.Invariants
namespace LeanVerify
theorem devgate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : devgate_lensMint st amt val = none := by
  simp [devgate_lensMint, hLock]

theorem devgate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * devgate_lensUnitCostWei) : devgate_lensMint st amt val = none := by
  unfold devgate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem devgate_lens_zero_owner_rejected (st : ContractState) :
    devgate_lensAcceptOwner st 0 = none := by
  simp [devgate_lensAcceptOwner]
end LeanVerify
