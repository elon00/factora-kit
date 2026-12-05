import LeanVerify.Transitions
namespace LeanVerify
def factora_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= factora_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
