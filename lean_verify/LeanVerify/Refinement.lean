import LeanVerify.Correctness
namespace LeanVerify
def quokka_friendly_rpcInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quokka_friendly_rpcMint quokka_friendly_rpcInit 2 (2 * quokka_friendly_rpcUnitCostWei)).isSome = true := by decide
example : quokka_friendly_rpcMint { quokka_friendly_rpcInit with locked := 2 } 1 quokka_friendly_rpcUnitCostWei = none := by decide
example : quokka_friendly_rpcAcceptOwner quokka_friendly_rpcInit 0 = none := by decide
end LeanVerify
