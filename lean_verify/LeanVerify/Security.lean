import LeanVerify.Invariants
namespace LeanVerify
theorem hydra_fault_regenerator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hydra_fault_regeneratorMint st amt val = none := by
  simp [hydra_fault_regeneratorMint, hLock]

theorem hydra_fault_regenerator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hydra_fault_regeneratorUnitCostWei) : hydra_fault_regeneratorMint st amt val = none := by
  unfold hydra_fault_regeneratorMint
  simp [Nat.not_le_of_lt hUnder]

theorem hydra_fault_regenerator_zero_owner_rejected (st : ContractState) :
    hydra_fault_regeneratorAcceptOwner st 0 = none := by
  simp [hydra_fault_regeneratorAcceptOwner]
end LeanVerify
