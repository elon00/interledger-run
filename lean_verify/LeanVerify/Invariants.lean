import LeanVerify.Transitions
namespace LeanVerify
def interledger_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= interledger_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
