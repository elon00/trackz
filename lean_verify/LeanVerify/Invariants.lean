import LeanVerify.Transitions
namespace LeanVerify
def trackzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= trackzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
