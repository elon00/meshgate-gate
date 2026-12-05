-- Grounded in meshgate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meshgate_gateUnitCostWei : Nat := 100000
def meshgate_gateMaxCap : Nat := 10000
def meshgate_gateDecimals : Nat := 18
inductive MeshgateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
