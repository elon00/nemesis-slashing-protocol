-- Grounded in nemesis-slashing-protocol (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nemesis_slashing_protocolUnitCostWei : Nat := 100000
def nemesis_slashing_protocolMaxCap : Nat := 10000
def nemesis_slashing_protocolDecimals : Nat := 18
inductive NemesisSlashingProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
