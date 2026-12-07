-- Grounded in hydra-fault-regenerator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hydra_fault_regeneratorUnitCostWei : Nat := 100000
def hydra_fault_regeneratorMaxCap : Nat := 10000
def hydra_fault_regeneratorDecimals : Nat := 18
inductive HydraFaultRegeneratorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
