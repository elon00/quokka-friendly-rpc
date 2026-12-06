import LeanVerify.Transitions
namespace LeanVerify
def quokka_friendly_rpcSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quokka_friendly_rpcMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
