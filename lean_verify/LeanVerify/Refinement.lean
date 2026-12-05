import LeanVerify.Correctness
namespace LeanVerify
def partitionx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (partitionx_kitMint partitionx_kitInit 2 (2 * partitionx_kitUnitCostWei)).isSome = true := by decide
example : partitionx_kitMint { partitionx_kitInit with locked := 2 } 1 partitionx_kitUnitCostWei = none := by decide
example : partitionx_kitAcceptOwner partitionx_kitInit 0 = none := by decide
end LeanVerify
