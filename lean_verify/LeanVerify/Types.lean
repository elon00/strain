-- Grounded in strain (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def strainUnitCostWei : Nat := 1
def strainMaxCap : Nat := 10000
def strainDecimals : Nat := 9
inductive StrainErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
