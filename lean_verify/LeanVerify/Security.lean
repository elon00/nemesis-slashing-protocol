import LeanVerify.Invariants
namespace LeanVerify
theorem nemesis_slashing_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nemesis_slashing_protocolMint st amt val = none := by
  simp [nemesis_slashing_protocolMint, hLock]

theorem nemesis_slashing_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nemesis_slashing_protocolUnitCostWei) : nemesis_slashing_protocolMint st amt val = none := by
  unfold nemesis_slashing_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem nemesis_slashing_protocol_zero_owner_rejected (st : ContractState) :
    nemesis_slashing_protocolAcceptOwner st 0 = none := by
  simp [nemesis_slashing_protocolAcceptOwner]
end LeanVerify
