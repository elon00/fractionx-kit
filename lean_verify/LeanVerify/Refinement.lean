import LeanVerify.Correctness
namespace LeanVerify
def fractionx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fractionx_kitMint fractionx_kitInit 2 (2 * fractionx_kitUnitCostWei)).isSome = true := by decide
example : fractionx_kitMint { fractionx_kitInit with locked := 2 } 1 fractionx_kitUnitCostWei = none := by decide
example : fractionx_kitAcceptOwner fractionx_kitInit 0 = none := by decide
end LeanVerify
