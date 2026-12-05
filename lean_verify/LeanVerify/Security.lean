import LeanVerify.Invariants
namespace LeanVerify
theorem lensgraph_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lensgraph_lensMint st amt val = none := by
  simp [lensgraph_lensMint, hLock]

theorem lensgraph_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lensgraph_lensUnitCostWei) : lensgraph_lensMint st amt val = none := by
  unfold lensgraph_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem lensgraph_lens_zero_owner_rejected (st : ContractState) :
    lensgraph_lensAcceptOwner st 0 = none := by
  simp [lensgraph_lensAcceptOwner]
end LeanVerify
