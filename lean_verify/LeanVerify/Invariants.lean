import LeanVerify.Transitions
namespace LeanVerify
def partitionx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= partitionx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
