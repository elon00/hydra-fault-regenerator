import LeanVerify.Transitions
namespace LeanVerify
def hydra_fault_regeneratorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hydra_fault_regeneratorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
