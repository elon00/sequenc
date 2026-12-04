import LeanVerify.Transitions
namespace LeanVerify
def sequencSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sequencMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
