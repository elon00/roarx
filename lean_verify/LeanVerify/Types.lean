-- Grounded in roarx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def roarxUnitCostWei : Nat := 1
def roarxMaxCap : Nat := 10000
def roarxDecimals : Nat := 9
inductive RoarxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
