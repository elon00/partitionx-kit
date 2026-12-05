-- Grounded in partitionx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def partitionx_kitUnitCostWei : Nat := 100000
def partitionx_kitMaxCap : Nat := 10000
def partitionx_kitDecimals : Nat := 18
inductive PartitionxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
