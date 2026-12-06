import LeanVerify.Invariants
namespace LeanVerify
theorem quokka_friendly_rpc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quokka_friendly_rpcMint st amt val = none := by
  simp [quokka_friendly_rpcMint, hLock]

theorem quokka_friendly_rpc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quokka_friendly_rpcUnitCostWei) : quokka_friendly_rpcMint st amt val = none := by
  unfold quokka_friendly_rpcMint
  simp [Nat.not_le_of_lt hUnder]

theorem quokka_friendly_rpc_zero_owner_rejected (st : ContractState) :
    quokka_friendly_rpcAcceptOwner st 0 = none := by
  simp [quokka_friendly_rpcAcceptOwner]
end LeanVerify
