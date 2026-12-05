import LeanVerify.Invariants
namespace LeanVerify
theorem sequenc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sequencMint st amt val = none := by
  simp [sequencMint, hLock]

theorem sequenc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sequencUnitCostWei) : sequencMint st amt val = none := by
  unfold sequencMint
  simp [Nat.not_le_of_lt hUnder]

theorem sequenc_zero_owner_rejected (st : ContractState) :
    sequencAcceptOwner st 0 = none := by
  simp [sequencAcceptOwner]
end LeanVerify
