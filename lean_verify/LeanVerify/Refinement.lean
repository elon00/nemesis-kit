import LeanVerify.Correctness
namespace LeanVerify
def nemesis_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nemesis_kitMint nemesis_kitInit 2 (2 * nemesis_kitUnitCostWei)).isSome = true := by decide
example : nemesis_kitMint { nemesis_kitInit with locked := 2 } 1 nemesis_kitUnitCostWei = none := by decide
example : nemesis_kitAcceptOwner nemesis_kitInit 0 = none := by decide
end LeanVerify
