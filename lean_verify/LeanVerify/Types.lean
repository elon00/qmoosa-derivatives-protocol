-- Grounded in qmoosa-derivatives-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_derivatives_protocolUnitCostWei : Nat := 100000
def qmoosa_derivatives_protocolMaxCap : Nat := 10000
def qmoosa_derivatives_protocolDecimals : Nat := 18
inductive QmoosaDerivativesProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
