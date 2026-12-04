import LeanVerify.Correctness
namespace LeanVerify
def hoistInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hoistMint hoistInit 2 (2 * hoistUnitCostWei)).isSome = true := by decide
example : hoistMint { hoistInit with locked := 2 } 1 hoistUnitCostWei = none := by decide
example : hoistAcceptOwner hoistInit 0 = none := by decide
end LeanVerify
