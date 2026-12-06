-- Grounded in z3proof-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def z3proof_kitUnitCostWei : Nat := 100000
def z3proof_kitMaxCap : Nat := 10000
def z3proof_kitDecimals : Nat := 18
inductive Z3ProofKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
