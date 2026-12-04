import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_derivatives_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_derivatives_protocolMint qmoosa_derivatives_protocolInit 2 (2 * qmoosa_derivatives_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_derivatives_protocolMint { qmoosa_derivatives_protocolInit with locked := 2 } 1 qmoosa_derivatives_protocolUnitCostWei = none := by decide
example : qmoosa_derivatives_protocolAcceptOwner qmoosa_derivatives_protocolInit 0 = none := by decide
end LeanVerify
