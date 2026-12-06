-- Grounded in veris-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veris_kitUnitCostWei : Nat := 100000
def veris_kitMaxCap : Nat := 10000
def veris_kitDecimals : Nat := 18
inductive VerisKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
