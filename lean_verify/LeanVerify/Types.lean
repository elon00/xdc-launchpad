-- Grounded in xdc-launchpad (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, packages/hardhat/contracts/XDCLaunchpadToken.sol, packages/hardhat/contracts/YourContract.sol)
namespace LeanVerify
def xdc_launchpadUnitCostWei : Nat := 100000
def xdc_launchpadMaxCap : Nat := 10000
def xdc_launchpadDecimals : Nat := 18
inductive XdcLaunchpadErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
