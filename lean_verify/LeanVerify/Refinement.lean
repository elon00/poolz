import LeanVerify.Correctness
namespace LeanVerify
def poolzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (poolzMint poolzInit 2 (2 * poolzUnitCostWei)).isSome = true := by decide
example : poolzMint { poolzInit with locked := 2 } 1 poolzUnitCostWei = none := by decide
example : poolzAcceptOwner poolzInit 0 = none := by decide
end LeanVerify
