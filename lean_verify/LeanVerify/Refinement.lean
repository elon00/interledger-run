import LeanVerify.Correctness
namespace LeanVerify
def interledger_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (interledger_runMint interledger_runInit 2 (2 * interledger_runUnitCostWei)).isSome = true := by decide
example : interledger_runMint { interledger_runInit with locked := 2 } 1 interledger_runUnitCostWei = none := by decide
example : interledger_runAcceptOwner interledger_runInit 0 = none := by decide
end LeanVerify
