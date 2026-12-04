import LeanVerify.Transitions
namespace LeanVerify
def hoistSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hoistMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
