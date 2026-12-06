-- Grounded in quokka-friendly-rpc (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quokka_friendly_rpcUnitCostWei : Nat := 100000
def quokka_friendly_rpcMaxCap : Nat := 10000
def quokka_friendly_rpcDecimals : Nat := 18
inductive QuokkaFriendlyRpcErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
