import LeanVerify.Invariants
namespace LeanVerify
theorem poolz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : poolzMint st amt val = none := by
  simp [poolzMint, hLock]

theorem poolz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * poolzUnitCostWei) : poolzMint st amt val = none := by
  unfold poolzMint
  simp [Nat.not_le_of_lt hUnder]

theorem poolz_zero_owner_rejected (st : ContractState) :
    poolzAcceptOwner st 0 = none := by
  simp [poolzAcceptOwner]
end LeanVerify
