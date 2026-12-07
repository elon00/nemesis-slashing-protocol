import LeanVerify.Correctness
namespace LeanVerify
def nemesis_slashing_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nemesis_slashing_protocolMint nemesis_slashing_protocolInit 2 (2 * nemesis_slashing_protocolUnitCostWei)).isSome = true := by decide
example : nemesis_slashing_protocolMint { nemesis_slashing_protocolInit with locked := 2 } 1 nemesis_slashing_protocolUnitCostWei = none := by decide
example : nemesis_slashing_protocolAcceptOwner nemesis_slashing_protocolInit 0 = none := by decide
end LeanVerify
