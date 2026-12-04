import LeanVerify.Transitions
namespace LeanVerify
def cardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
