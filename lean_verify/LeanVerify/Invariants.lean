import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_multisig_vault_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_multisig_vault_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
