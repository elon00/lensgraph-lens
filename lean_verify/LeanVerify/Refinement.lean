import LeanVerify.Correctness
namespace LeanVerify
def lensgraph_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lensgraph_lensMint lensgraph_lensInit 2 (2 * lensgraph_lensUnitCostWei)).isSome = true := by decide
example : lensgraph_lensMint { lensgraph_lensInit with locked := 2 } 1 lensgraph_lensUnitCostWei = none := by decide
example : lensgraph_lensAcceptOwner lensgraph_lensInit 0 = none := by decide
end LeanVerify
