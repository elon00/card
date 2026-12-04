import LeanVerify.Correctness
namespace LeanVerify
def cardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cardMint cardInit 2 (2 * cardUnitCostWei)).isSome = true := by decide
example : cardMint { cardInit with locked := 2 } 1 cardUnitCostWei = none := by decide
example : cardAcceptOwner cardInit 0 = none := by decide
end LeanVerify
