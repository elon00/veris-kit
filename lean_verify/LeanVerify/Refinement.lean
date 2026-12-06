import LeanVerify.Correctness
namespace LeanVerify
def veris_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veris_kitMint veris_kitInit 2 (2 * veris_kitUnitCostWei)).isSome = true := by decide
example : veris_kitMint { veris_kitInit with locked := 2 } 1 veris_kitUnitCostWei = none := by decide
example : veris_kitAcceptOwner veris_kitInit 0 = none := by decide
end LeanVerify
