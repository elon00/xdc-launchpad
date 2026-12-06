import LeanVerify.Security
namespace LeanVerify
theorem xdc_launchpad_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : xdc_launchpadMint st amt val = some st') :
    st'.totalSupply <= xdc_launchpadMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold xdc_launchpadMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem xdc_launchpad_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : xdc_launchpadMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold xdc_launchpadMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
