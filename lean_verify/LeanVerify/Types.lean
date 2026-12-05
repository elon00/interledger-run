-- Grounded in interledger-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def interledger_runUnitCostWei : Nat := 100000
def interledger_runMaxCap : Nat := 10000
def interledger_runDecimals : Nat := 18
inductive InterledgerRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
