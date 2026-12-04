import LeanVerify.Correctness
namespace LeanVerify
def chromInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chromMint chromInit 2 (2 * chromUnitCostWei)).isSome = true := by decide
example : chromMint { chromInit with locked := 2 } 1 chromUnitCostWei = none := by decide
example : chromAcceptOwner chromInit 0 = none := by decide
end LeanVerify
