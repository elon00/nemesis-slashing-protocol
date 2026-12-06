import LeanVerify.State
namespace LeanVerify
def nemesis_slashing_protocolMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * nemesis_slashing_protocolUnitCostWei then none
  else if st.totalSupply + amount > nemesis_slashing_protocolMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def nemesis_slashing_protocolAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
