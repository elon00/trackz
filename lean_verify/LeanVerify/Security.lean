import LeanVerify.Invariants
namespace LeanVerify
theorem trackz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : trackzMint st amt val = none := by
  simp [trackzMint, hLock]

theorem trackz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * trackzUnitCostWei) : trackzMint st amt val = none := by
  unfold trackzMint
  simp [Nat.not_le_of_lt hUnder]

theorem trackz_zero_owner_rejected (st : ContractState) :
    trackzAcceptOwner st 0 = none := by
  simp [trackzAcceptOwner]
end LeanVerify
