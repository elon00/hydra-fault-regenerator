import LeanVerify.Security
namespace LeanVerify
theorem hydra_fault_regenerator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hydra_fault_regeneratorMint st amt val = some st') :
    st'.totalSupply <= hydra_fault_regeneratorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hydra_fault_regeneratorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hydra_fault_regenerator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hydra_fault_regeneratorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hydra_fault_regeneratorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
