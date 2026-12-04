-- Grounded in crestm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crestmUnitCostWei : Nat := 1
def crestmMaxCap : Nat := 10000
def crestmDecimals : Nat := 9
inductive CrestmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
