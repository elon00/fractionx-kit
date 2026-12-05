import LeanVerify.Invariants
namespace LeanVerify
theorem fractionx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fractionx_kitMint st amt val = none := by
  simp [fractionx_kitMint, hLock]

theorem fractionx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fractionx_kitUnitCostWei) : fractionx_kitMint st amt val = none := by
  unfold fractionx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem fractionx_kit_zero_owner_rejected (st : ContractState) :
    fractionx_kitAcceptOwner st 0 = none := by
  simp [fractionx_kitAcceptOwner]
end LeanVerify
