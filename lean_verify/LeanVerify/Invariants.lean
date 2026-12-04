import LeanVerify.Transitions
namespace LeanVerify
def crestmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crestmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
