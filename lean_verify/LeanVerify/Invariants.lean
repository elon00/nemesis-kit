import LeanVerify.Transitions
namespace LeanVerify
def nemesis_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nemesis_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
