import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_multisig_vault_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_multisig_vault_protocolMint st amt val = none := by
  simp [qmoosa_dao_multisig_vault_protocolMint, hLock]

theorem qmoosa_dao_multisig_vault_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_multisig_vault_protocolUnitCostWei) : qmoosa_dao_multisig_vault_protocolMint st amt val = none := by
  unfold qmoosa_dao_multisig_vault_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_multisig_vault_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_multisig_vault_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_dao_multisig_vault_protocolAcceptOwner]
end LeanVerify
