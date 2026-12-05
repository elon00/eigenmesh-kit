import LeanVerify.Correctness
namespace LeanVerify
def eigenmesh_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eigenmesh_kitMint eigenmesh_kitInit 2 (2 * eigenmesh_kitUnitCostWei)).isSome = true := by decide
example : eigenmesh_kitMint { eigenmesh_kitInit with locked := 2 } 1 eigenmesh_kitUnitCostWei = none := by decide
example : eigenmesh_kitAcceptOwner eigenmesh_kitInit 0 = none := by decide
end LeanVerify
