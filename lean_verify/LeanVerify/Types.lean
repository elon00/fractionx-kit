-- Grounded in fractionx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fractionx_kitUnitCostWei : Nat := 100000
def fractionx_kitMaxCap : Nat := 10000
def fractionx_kitDecimals : Nat := 18
inductive FractionxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
