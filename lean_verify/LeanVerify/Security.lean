import LeanVerify.Invariants
namespace LeanVerify
theorem nemesis_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nemesis_kitMint st amt val = none := by
  simp [nemesis_kitMint, hLock]

theorem nemesis_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nemesis_kitUnitCostWei) : nemesis_kitMint st amt val = none := by
  unfold nemesis_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem nemesis_kit_zero_owner_rejected (st : ContractState) :
    nemesis_kitAcceptOwner st 0 = none := by
  simp [nemesis_kitAcceptOwner]
end LeanVerify
