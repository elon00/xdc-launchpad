import LeanVerify.Invariants
namespace LeanVerify
theorem xdc_launchpad_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : xdc_launchpadMint st amt val = none := by
  simp [xdc_launchpadMint, hLock]

theorem xdc_launchpad_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * xdc_launchpadUnitCostWei) : xdc_launchpadMint st amt val = none := by
  unfold xdc_launchpadMint
  simp [Nat.not_le_of_lt hUnder]

theorem xdc_launchpad_zero_owner_rejected (st : ContractState) :
    xdc_launchpadAcceptOwner st 0 = none := by
  simp [xdc_launchpadAcceptOwner]
end LeanVerify
