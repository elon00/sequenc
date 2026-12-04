import LeanVerify.Correctness
namespace LeanVerify
def sequencInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sequencMint sequencInit 2 (2 * sequencUnitCostWei)).isSome = true := by decide
example : sequencMint { sequencInit with locked := 2 } 1 sequencUnitCostWei = none := by decide
example : sequencAcceptOwner sequencInit 0 = none := by decide
end LeanVerify
