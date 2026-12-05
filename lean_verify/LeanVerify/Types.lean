-- Grounded in gossips-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gossips_lensUnitCostWei : Nat := 100000
def gossips_lensMaxCap : Nat := 10000
def gossips_lensDecimals : Nat := 18
inductive GossipsLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
