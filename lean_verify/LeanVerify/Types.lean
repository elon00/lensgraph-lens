-- Grounded in lensgraph-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lensgraph_lensUnitCostWei : Nat := 100000
def lensgraph_lensMaxCap : Nat := 10000
def lensgraph_lensDecimals : Nat := 18
inductive LensgraphLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
