import LeanVerify.Transitions
namespace LeanVerify
def veris_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veris_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
