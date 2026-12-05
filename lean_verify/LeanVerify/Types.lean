-- Grounded in eigenmesh-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eigenmesh_kitUnitCostWei : Nat := 100000
def eigenmesh_kitMaxCap : Nat := 10000
def eigenmesh_kitDecimals : Nat := 18
inductive EigenmeshKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
