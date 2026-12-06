import LeanVerify.Invariants
namespace LeanVerify
theorem veris_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veris_kitMint st amt val = none := by
  simp [veris_kitMint, hLock]

theorem veris_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veris_kitUnitCostWei) : veris_kitMint st amt val = none := by
  unfold veris_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem veris_kit_zero_owner_rejected (st : ContractState) :
    veris_kitAcceptOwner st 0 = none := by
  simp [veris_kitAcceptOwner]
end LeanVerify
