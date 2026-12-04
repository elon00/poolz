-- Grounded in poolz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def poolzUnitCostWei : Nat := 1
def poolzMaxCap : Nat := 10000
def poolzDecimals : Nat := 9
inductive PoolzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
