import LeanVerify.Correctness
namespace LeanVerify
def telematix_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (telematix_kitMint telematix_kitInit 2 (2 * telematix_kitUnitCostWei)).isSome = true := by decide
example : telematix_kitMint { telematix_kitInit with locked := 2 } 1 telematix_kitUnitCostWei = none := by decide
example : telematix_kitAcceptOwner telematix_kitInit 0 = none := by decide
end LeanVerify
