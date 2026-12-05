-- Grounded in bazaarx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bazaarx_lensUnitCostWei : Nat := 100000
def bazaarx_lensMaxCap : Nat := 10000
def bazaarx_lensDecimals : Nat := 18
inductive BazaarxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
