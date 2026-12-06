import LeanVerify.Correctness
namespace LeanVerify
def hydra_fault_regeneratorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hydra_fault_regeneratorMint hydra_fault_regeneratorInit 2 (2 * hydra_fault_regeneratorUnitCostWei)).isSome = true := by decide
example : hydra_fault_regeneratorMint { hydra_fault_regeneratorInit with locked := 2 } 1 hydra_fault_regeneratorUnitCostWei = none := by decide
example : hydra_fault_regeneratorAcceptOwner hydra_fault_regeneratorInit 0 = none := by decide
end LeanVerify
