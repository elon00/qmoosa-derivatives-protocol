import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_derivatives_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_derivatives_protocolMint st amt val = none := by
  simp [qmoosa_derivatives_protocolMint, hLock]

theorem qmoosa_derivatives_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_derivatives_protocolUnitCostWei) : qmoosa_derivatives_protocolMint st amt val = none := by
  unfold qmoosa_derivatives_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_derivatives_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_derivatives_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_derivatives_protocolAcceptOwner]
end LeanVerify
