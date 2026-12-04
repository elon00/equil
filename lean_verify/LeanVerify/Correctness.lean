import LeanVerify.Security
namespace LeanVerify
theorem equil_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : equilMint st amt val = some st') :
    st'.totalSupply <= equilMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold equilMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem equil_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : equilMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold equilMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
