import LeanVerify.Security
namespace LeanVerify
theorem bubo_nocturnal_auditor_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bubo_nocturnal_auditorMint st amt val = some st') :
    st'.totalSupply <= bubo_nocturnal_auditorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bubo_nocturnal_auditorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bubo_nocturnal_auditor_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bubo_nocturnal_auditorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bubo_nocturnal_auditorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
