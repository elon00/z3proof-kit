import LeanVerify.Correctness
namespace LeanVerify
def z3proof_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (z3proof_kitMint z3proof_kitInit 2 (2 * z3proof_kitUnitCostWei)).isSome = true := by decide
example : z3proof_kitMint { z3proof_kitInit with locked := 2 } 1 z3proof_kitUnitCostWei = none := by decide
example : z3proof_kitAcceptOwner z3proof_kitInit 0 = none := by decide
end LeanVerify
