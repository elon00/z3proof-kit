import LeanVerify.Transitions
namespace LeanVerify
def z3proof_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= z3proof_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
