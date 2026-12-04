-- Grounded in aetherx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aetherxUnitCostWei : Nat := 1
def aetherxMaxCap : Nat := 10000
def aetherxDecimals : Nat := 9
inductive AetherxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
