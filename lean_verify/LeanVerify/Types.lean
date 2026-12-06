-- Grounded in telematix-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def telematix_kitUnitCostWei : Nat := 100000
def telematix_kitMaxCap : Nat := 10000
def telematix_kitDecimals : Nat := 18
inductive TelematixKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
