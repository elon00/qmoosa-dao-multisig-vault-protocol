-- Grounded in qmoosa-dao-multisig-vault-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_multisig_vault_protocolUnitCostWei : Nat := 100000
def qmoosa_dao_multisig_vault_protocolMaxCap : Nat := 10000
def qmoosa_dao_multisig_vault_protocolDecimals : Nat := 18
inductive QmoosaDaoMultisigVaultProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
