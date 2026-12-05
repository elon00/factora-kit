import LeanVerify.Correctness
namespace LeanVerify
def factora_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (factora_kitMint factora_kitInit 2 (2 * factora_kitUnitCostWei)).isSome = true := by decide
example : factora_kitMint { factora_kitInit with locked := 2 } 1 factora_kitUnitCostWei = none := by decide
example : factora_kitAcceptOwner factora_kitInit 0 = none := by decide
end LeanVerify
