import LeanVerify.Correctness
namespace LeanVerify
def strainInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (strainMint strainInit 2 (2 * strainUnitCostWei)).isSome = true := by decide
example : strainMint { strainInit with locked := 2 } 1 strainUnitCostWei = none := by decide
example : strainAcceptOwner strainInit 0 = none := by decide
end LeanVerify
