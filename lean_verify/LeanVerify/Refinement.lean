import LeanVerify.Correctness
namespace LeanVerify
def xdc_launchpadInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (xdc_launchpadMint xdc_launchpadInit 2 (2 * xdc_launchpadUnitCostWei)).isSome = true := by decide
example : xdc_launchpadMint { xdc_launchpadInit with locked := 2 } 1 xdc_launchpadUnitCostWei = none := by decide
example : xdc_launchpadAcceptOwner xdc_launchpadInit 0 = none := by decide
end LeanVerify
