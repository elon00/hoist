-- Grounded in hoist (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hoistUnitCostWei : Nat := 1
def hoistMaxCap : Nat := 10000
def hoistDecimals : Nat := 9
inductive HoistErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
