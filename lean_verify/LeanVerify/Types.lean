-- Grounded in breakerx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def breakerx_runUnitCostWei : Nat := 100000
def breakerx_runMaxCap : Nat := 10000
def breakerx_runDecimals : Nat := 18
inductive BreakerxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
