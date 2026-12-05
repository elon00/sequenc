-- Grounded in sequenc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sequencUnitCostWei : Nat := 1
def sequencMaxCap : Nat := 10000
def sequencDecimals : Nat := 9
inductive SequencErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
