import LeanVerify.Correctness
namespace LeanVerify
def gossips_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gossips_lensMint gossips_lensInit 2 (2 * gossips_lensUnitCostWei)).isSome = true := by decide
example : gossips_lensMint { gossips_lensInit with locked := 2 } 1 gossips_lensUnitCostWei = none := by decide
example : gossips_lensAcceptOwner gossips_lensInit 0 = none := by decide
end LeanVerify
