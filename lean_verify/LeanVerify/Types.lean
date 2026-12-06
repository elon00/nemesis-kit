-- Grounded in nemesis-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nemesis_kitUnitCostWei : Nat := 100000
def nemesis_kitMaxCap : Nat := 10000
def nemesis_kitDecimals : Nat := 18
inductive NemesisKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
