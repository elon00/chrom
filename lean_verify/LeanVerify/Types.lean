-- Grounded in chrom (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chromUnitCostWei : Nat := 1
def chromMaxCap : Nat := 10000
def chromDecimals : Nat := 9
inductive ChromErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
