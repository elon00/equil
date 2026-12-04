-- Grounded in equil (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def equilUnitCostWei : Nat := 1
def equilMaxCap : Nat := 10000
def equilDecimals : Nat := 9
inductive EquilErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
