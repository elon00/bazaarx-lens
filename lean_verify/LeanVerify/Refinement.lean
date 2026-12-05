import LeanVerify.Correctness
namespace LeanVerify
def bazaarx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bazaarx_lensMint bazaarx_lensInit 2 (2 * bazaarx_lensUnitCostWei)).isSome = true := by decide
example : bazaarx_lensMint { bazaarx_lensInit with locked := 2 } 1 bazaarx_lensUnitCostWei = none := by decide
example : bazaarx_lensAcceptOwner bazaarx_lensInit 0 = none := by decide
end LeanVerify
