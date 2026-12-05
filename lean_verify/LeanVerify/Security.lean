import LeanVerify.Invariants
namespace LeanVerify
theorem factora_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : factora_kitMint st amt val = none := by
  simp [factora_kitMint, hLock]

theorem factora_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * factora_kitUnitCostWei) : factora_kitMint st amt val = none := by
  unfold factora_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem factora_kit_zero_owner_rejected (st : ContractState) :
    factora_kitAcceptOwner st 0 = none := by
  simp [factora_kitAcceptOwner]
end LeanVerify
