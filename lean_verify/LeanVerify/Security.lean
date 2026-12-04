import LeanVerify.Invariants
namespace LeanVerify
theorem equil_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : equilMint st amt val = none := by
  simp [equilMint, hLock]

theorem equil_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * equilUnitCostWei) : equilMint st amt val = none := by
  unfold equilMint
  simp [Nat.not_le_of_lt hUnder]

theorem equil_zero_owner_rejected (st : ContractState) :
    equilAcceptOwner st 0 = none := by
  simp [equilAcceptOwner]
end LeanVerify
