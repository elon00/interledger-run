import LeanVerify.Invariants
namespace LeanVerify
theorem interledger_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : interledger_runMint st amt val = none := by
  simp [interledger_runMint, hLock]

theorem interledger_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * interledger_runUnitCostWei) : interledger_runMint st amt val = none := by
  unfold interledger_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem interledger_run_zero_owner_rejected (st : ContractState) :
    interledger_runAcceptOwner st 0 = none := by
  simp [interledger_runAcceptOwner]
end LeanVerify
