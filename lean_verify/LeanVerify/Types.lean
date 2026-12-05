-- Grounded in factora-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def factora_kitUnitCostWei : Nat := 100000
def factora_kitMaxCap : Nat := 10000
def factora_kitDecimals : Nat := 18
inductive FactoraKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
