import LeanVerify.Invariants
namespace LeanVerify
theorem z3proof_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : z3proof_kitMint st amt val = none := by
  simp [z3proof_kitMint, hLock]

theorem z3proof_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * z3proof_kitUnitCostWei) : z3proof_kitMint st amt val = none := by
  unfold z3proof_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem z3proof_kit_zero_owner_rejected (st : ContractState) :
    z3proof_kitAcceptOwner st 0 = none := by
  simp [z3proof_kitAcceptOwner]
end LeanVerify
