import LeanVerify.Correctness
namespace LeanVerify
def breakerx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (breakerx_runMint breakerx_runInit 2 (2 * breakerx_runUnitCostWei)).isSome = true := by decide
example : breakerx_runMint { breakerx_runInit with locked := 2 } 1 breakerx_runUnitCostWei = none := by decide
example : breakerx_runAcceptOwner breakerx_runInit 0 = none := by decide
end LeanVerify
