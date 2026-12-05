-- Grounded in trackz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def trackzUnitCostWei : Nat := 1
def trackzMaxCap : Nat := 10000
def trackzDecimals : Nat := 9
inductive TrackzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
