import LeanVerify.Transitions
namespace LeanVerify
def aetherxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aetherxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
