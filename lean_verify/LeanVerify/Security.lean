import LeanVerify.Invariants
namespace LeanVerify
theorem breakerx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : breakerx_runMint st amt val = none := by
  simp [breakerx_runMint, hLock]

theorem breakerx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * breakerx_runUnitCostWei) : breakerx_runMint st amt val = none := by
  unfold breakerx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem breakerx_run_zero_owner_rejected (st : ContractState) :
    breakerx_runAcceptOwner st 0 = none := by
  simp [breakerx_runAcceptOwner]
end LeanVerify
