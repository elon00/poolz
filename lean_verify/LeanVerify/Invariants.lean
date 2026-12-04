import LeanVerify.Transitions
namespace LeanVerify
def poolzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= poolzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
