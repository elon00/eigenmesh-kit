import LeanVerify.Transitions
namespace LeanVerify
def eigenmesh_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eigenmesh_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
